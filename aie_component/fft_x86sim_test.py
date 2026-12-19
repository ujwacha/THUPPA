#!/usr/bin/env python3
"""Generate IQ test vectors, run the AIE FFT graph in x86sim, and compare.

The graph in ``src/graph.h`` contains two FFT groups:

    range : 3 x 2048-point FFTs (TP_SHIFT=11), PLIO files 0..2
    angle : 8 x 128-point  FFTs (TP_SHIFT=7),  PLIO files 3..10

Every FFT has a single 128-bit PLIO input and a single 128-bit PLIO output
(VEK280 / AIE-ML exposes one stream per FFT).

128-bit PLIO file format (UG1076 "TXT File Format"):

    * 128 bits / 32 bits-per-cint16 = 4 cint16 values per line
    * one cint16 is written as two integers: real imag
    * therefore each line has 8 integers:
          r0 i0  r1 i1  r2 i2  r3 i3
    * the first sample on a line occupies the LOWEST bits of the 128-bit bus
      (lane 0 = bits [31:0], lane 3 = bits [127:96])
    * 2048-point frames use 512 lines; 128-point frames use 32 lines

The script writes:

    data/temp_input{0..10}.txt

runs ``x86simulator`` from ``build/x86sim``, and reads:

    build/x86sim/x86simulator_output/data/temp_output{0..10}.txt

Only the Python standard library is used.
"""

from __future__ import annotations

import argparse
import cmath
import math
import re
import shlex
import shutil
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DATA = ROOT / "data"
GRAPH = ROOT / "src/graph.h"
BUILD = ROOT / "build/x86sim"
OUTPUT_DIR = BUILD / "x86simulator_output/data"
SETTINGS = Path("/home/light/FPGA/2026.1/Vitis/settings64.sh")
FALLBACK_X86SIM = Path("/home/light/FPGA/2026.1/Vitis/aietools/bin/x86simulator")

PLIO_BITS = 128
CINT16_BITS = 32
CINT16_PER_BEAT = PLIO_BITS // CINT16_BITS  # 4 cint16 per 128-bit beat

GROUP_SPECS = {
    "range": {"point": 2048, "streams": 3, "plio_base": 0},
    "angle": {"point": 128, "streams": 8, "plio_base": 3},
}
ALL_GROUPS = ("range", "angle")


def read_graph_params() -> dict[int, dict[str, int]]:
    """Parse all FFT instances from src/graph.h and validate them per group."""
    text = GRAPH.read_text()
    # Strip C/C++ comments so the template arguments can be parsed simply.
    text = re.sub(r"//[^\n]*", "", text)
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
    pattern = (
        r"dsp::fft_ifft_dit_1ch_graph<\s*cint16\s*,\s*cint16\s*,\s*"
        r"(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)"
    )
    matches = re.findall(pattern, text, re.S)
    if not matches:
        raise SystemExit(f"could not parse FFT parameters from {GRAPH}")

    instances = []
    for m in matches:
        point, nifft, shift, casc, dyn, window, api, parallel = map(int, m)
        if nifft != 1:
            raise SystemExit(f"this test expects forward FFT (TP_FFT_NIFFT=1), got {nifft}")
        if parallel != 0:
            raise SystemExit(
                f"this test only supports TP_PARALLEL_POWER=0, found {parallel}"
            )
        if window != point:
            raise SystemExit(
                f"this test expects TP_WINDOW_VSIZE == TP_POINT_SIZE, found {window} != {point}"
            )
        if point % CINT16_PER_BEAT != 0:
            raise SystemExit(
                f"TP_POINT_SIZE={point} is not a multiple of {CINT16_PER_BEAT} cint16/beat"
            )
        instances.append((point, shift, casc, dyn, api))

    by_point: dict[int, dict[str, int]] = {}
    for group, spec in GROUP_SPECS.items():
        point = spec["point"]
        found = [inst for inst in instances if inst[0] == point]
        if len(found) != spec["streams"]:
            raise SystemExit(
                f"{group}: expected {spec['streams']} FFT instances with "
                f"TP_POINT_SIZE={point}, found {len(found)}"
            )
        if any(inst != found[0] for inst in found[1:]):
            raise SystemExit(f"{group}: FFT instances must use identical parameters")
        by_point[point] = {"shift": found[0][1], "streams": len(found)}

    expected_total = sum(spec["streams"] for spec in GROUP_SPECS.values())
    if len(instances) != expected_total:
        raise SystemExit(
            f"expected {expected_total} FFT instances in {GRAPH}, found {len(instances)}"
        )
    return by_point


GRAPH_PARAMS = read_graph_params()


def group_shift(group: str) -> int:
    return GRAPH_PARAMS[GROUP_SPECS[group]["point"]]["shift"]


def fft(a: list[complex]) -> list[complex]:
    """Iterative radix-2 FFT, natural-order input and output."""
    a = [complex(v) for v in a]
    n = len(a)
    j = 0
    for i in range(1, n):
        bit = n >> 1
        while j & bit:
            j ^= bit
            bit >>= 1
        j ^= bit
        if i < j:
            a[i], a[j] = a[j], a[i]

    length = 2
    while length <= n:
        ang = -2.0 * math.pi / length
        wlen = complex(math.cos(ang), math.sin(ang))
        half = length // 2
        for start in range(0, n, length):
            w = 1.0 + 0.0j
            for k in range(start, start + half):
                u = a[k]
                v = a[k + half] * w
                a[k] = u + v
                a[k + half] = u - v
                w *= wlen
        length <<= 1
    return a


def quantize_cint16(x: list[complex]) -> list[complex]:
    """Clamp/round samples exactly as the cint16 PLIO input."""
    out = []
    for v in x:
        re = max(-32768, min(32767, int(round(v.real))))
        im = max(-32768, min(32767, int(round(v.imag))))
        out.append(complex(re, im))
    return out


def tone_specs(group: str) -> list[tuple[int, float, float]]:
    if group == "range":
        # Three range streams at distinct exact FFT bins.
        return [
            (10, 12000.0, 0.0),
            (100, 8000.0, math.pi / 3),
            (300, 5000.0, -math.pi / 4),
        ]
    # Eight angle streams spread across the 128 bins.
    bins = [3, 7, 13, 21, 37, 53, 79, 101]
    amps = [12000.0, 10000.0, 9000.0, 11000.0, 8000.0, 12000.0, 7000.0, 10000.0]
    phases = [0.0, 0.25, 0.5, 0.75, 1.0, -0.3, -0.6, -0.9]
    return list(zip(bins, amps, phases))


def make_streams(group: str, case: str) -> list[list[complex]]:
    """Return one quantized frame per stream in the selected FFT group."""
    spec = GROUP_SPECS[group]
    n = spec["point"]
    n_range = range(n)
    streams: list[list[complex]] = []

    if case == "tones":
        # One complex tone per stream at an exact FFT bin.
        for k, amp, phase in tone_specs(group):
            x = [
                amp * cmath.exp(1j * (2.0 * math.pi * k * i / n + phase))
                for i in n_range
            ]
            streams.append(quantize_cint16(x))
    elif case == "real_tone":
        # Real cosine: conjugate peaks at bin k and N-k (each at amp / 2).
        for k, amp, phase in tone_specs(group):
            x = [
                amp * math.cos(2.0 * math.pi * k * i / n + phase)
                for i in n_range
            ]
            streams.append(quantize_cint16(x))
    elif case == "chirp":
        if group == "range":
            specs = [
                (20.0, 400.0, 12000.0, 0.0),
                (100.0, 700.0, 8000.0, 0.4),
                (400.0, 1300.0, 6000.0, -0.5),
            ]
        else:
            specs = [
                (2.0, 20.0, 12000.0, 0.0),
                (10.0, 40.0, 10000.0, 0.3),
                (20.0, 60.0, 9000.0, 0.6),
                (30.0, 80.0, 11000.0, 0.9),
                (40.0, 100.0, 8000.0, -0.2),
                (50.0, 110.0, 12000.0, -0.5),
                (60.0, 120.0, 7000.0, -0.8),
                (25.0, 90.0, 10000.0, 1.2),
            ]
        for f0, f1, amp, phase in specs:
            x = []
            for i in n_range:
                ph = phase + 2.0 * math.pi / n * (
                    f0 * i + 0.5 * (f1 - f0) * i * i / (n - 1)
                )
                x.append(amp * cmath.exp(1j * ph))
            streams.append(quantize_cint16(x))
    else:
        raise ValueError(f"unknown case {case!r}")

    if len(streams) != spec["streams"]:
        raise SystemExit(f"{group}: generated {len(streams)} streams, expected {spec['streams']}")
    return streams


def write_inputs(group: str, streams: list[list[complex]]) -> None:
    spec = GROUP_SPECS[group]
    n = spec["point"]
    base = spec["plio_base"]
    DATA.mkdir(parents=True, exist_ok=True)
    for local_index, x in enumerate(streams):
        if len(x) != n:
            raise SystemExit(f"{group} stream {local_index}: expected {n} samples, got {len(x)}")
        path = DATA / f"temp_input{base + local_index}.txt"
        with path.open("w") as f:
            for start in range(0, n, CINT16_PER_BEAT):
                fields = []
                for j in range(CINT16_PER_BEAT):
                    v = x[start + j]
                    fields.append(str(int(v.real)))
                    fields.append(str(int(v.imag)))
                f.write(" ".join(fields) + "\n")
        print(
            f"wrote {path} ({len(x)} cint16 samples, "
            f"{n // CINT16_PER_BEAT} lines x {2 * CINT16_PER_BEAT} ints)"
        )


def _read_plio_file(path: Path, n: int, what: str) -> list[complex]:
    if not path.exists():
        raise SystemExit(f"missing {what}: {path}")
    samples: list[complex] = []
    expected_fields = 2 * CINT16_PER_BEAT
    for line_no, line in enumerate(path.read_text().splitlines(), 1):
        fields = line.split()
        if not fields:
            continue
        if len(fields) != expected_fields:
            raise SystemExit(
                f"{path}:{line_no}: expected {expected_fields} ints "
                f"({CINT16_PER_BEAT} cint16) per 128-bit PLIO line, "
                f"got {len(fields)}"
            )
        ints = [int(v) for v in fields]
        for j in range(0, len(ints), 2):
            samples.append(complex(ints[j], ints[j + 1]))
    if len(samples) != n:
        raise SystemExit(
            f"{path}: expected {n} cint16 samples "
            f"({n // CINT16_PER_BEAT} lines), got {len(samples)}"
        )
    return samples


def read_inputs(group: str) -> list[list[complex]]:
    spec = GROUP_SPECS[group]
    n = spec["point"]
    base = spec["plio_base"]
    return [
        _read_plio_file(DATA / f"temp_input{base + si}.txt", n, "input")
        for si in range(spec["streams"])
    ]


def read_outputs(group: str) -> list[list[complex]]:
    spec = GROUP_SPECS[group]
    n = spec["point"]
    base = spec["plio_base"]
    return [
        _read_plio_file(OUTPUT_DIR / f"temp_output{base + si}.txt", n, "output")
        for si in range(spec["streams"])
    ]


def simulator_command() -> list[str]:
    sim_args = ["x86simulator", "--pkg-dir=./Work", "--i=../../"]
    exe = shutil.which("x86simulator")
    if exe:
        return [exe] + sim_args[1:]
    if SETTINGS.exists():
        # x86simulator needs the Vitis environment (PATH, LD_LIBRARY_PATH, ...).
        script = (
            f"source {shlex.quote(str(SETTINGS))} >/dev/null 2>&1 || true; "
            "exec x86simulator --pkg-dir=./Work --i=../../"
        )
        return ["bash", "-c", script]
    if FALLBACK_X86SIM.exists():
        return [str(FALLBACK_X86SIM)] + sim_args[1:]
    raise SystemExit(
        "x86simulator not found; source the Vitis settings64.sh environment"
    )


def all_plio_indices() -> list[int]:
    indices = []
    for spec in GROUP_SPECS.values():
        indices.extend(range(spec["plio_base"], spec["plio_base"] + spec["streams"]))
    return indices


def run_sim() -> None:
    if not (BUILD / "Work").is_dir():
        raise SystemExit(
            f"missing {BUILD / 'Work'}; build the aie_component x86sim target first"
        )
    # Remove stale results so a failed simulation cannot be mistaken for a pass.
    for index in all_plio_indices():
        path = OUTPUT_DIR / f"temp_output{index}.txt"
        if path.exists():
            path.unlink()
    print("running x86simulator...")
    subprocess.run(simulator_command(), cwd=BUILD, check=True)


def report(
    group: str, name: str, xs: list[list[complex]], ys: list[list[complex]]
) -> bool:
    spec = GROUP_SPECS[group]
    n = spec["point"]
    shift = group_shift(group)
    base = spec["plio_base"]
    scale = 1 << shift
    print(
        f"\n[{group}] case: {name}  (N={n}, shift={shift}, "
        f"PLIO={PLIO_BITS} bits = {CINT16_PER_BEAT} cint16/beat, "
        f"temp_output{base}..{base + spec['streams'] - 1})"
    )
    all_ok = True
    top_k = 5 if spec["streams"] <= 3 else 3
    for si, (x, y) in enumerate(zip(xs, ys)):
        expected = [v / scale for v in fft(x)]
        errors = [abs(y[k] - expected[k]) for k in range(n)]
        max_err = max(errors)
        rms_err = math.sqrt(sum(e * e for e in errors) / n)
        corr_num = sum(y[k] * expected[k].conjugate() for k in range(n))
        corr_den = math.sqrt(
            sum(abs(y[k]) ** 2 for k in range(n))
            * sum(abs(expected[k]) ** 2 for k in range(n))
        )
        corr = abs(corr_num) / corr_den if corr_den else 0.0
        ok = corr > 0.999 and max_err < 5.0
        all_ok = all_ok and ok

        print(f"  stream {si} (temp_output{base + si}.txt):")
        print(f"    max |error| : {max_err:.3f}")
        print(f"    rms |error| : {rms_err:.3f}")
        print(f"    correlation : {corr:.9f}")
        top = sorted(range(n), key=lambda k: abs(y[k]), reverse=True)[:top_k]
        print("    top output bins:")
        for k in top:
            got = y[k]
            exp = expected[k]
            print(
                f"      bin {k:4d}: got {abs(got):9.3f} @ "
                f"{math.degrees(cmath.phase(got)):8.2f} deg | "
                f"expected {abs(exp):9.3f} @ "
                f"{math.degrees(cmath.phase(exp)):8.2f} deg"
            )
        print("    result:", "PASS" if ok else "FAIL")
    print("  overall:", "PASS" if all_ok else "FAIL")
    return all_ok


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--group",
        choices=["range", "angle", "all"],
        default="all",
        help="FFT group to check (default: all)",
    )
    parser.add_argument(
        "--case",
        choices=["tones", "real_tone", "chirp"],
        default="tones",
        help="test vector to generate/check (default: tones)",
    )
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument(
        "--generate-only",
        "--no-run",
        action="store_true",
        help="only generate data/temp_input*.txt",
    )
    mode.add_argument(
        "--check-only",
        action="store_true",
        help="compare existing data/temp_input*.txt and x86sim output",
    )
    args = parser.parse_args()

    selected = list(ALL_GROUPS) if args.group == "all" else [args.group]
    all_ok = True

    if args.check_only:
        for group in selected:
            xs = read_inputs(group)
            ys = read_outputs(group)
            all_ok = report(group, args.case, xs, ys) and all_ok
        return 0 if all_ok else 1

    # x86sim has active input PLIOs for every group, so always supply inputs
    # for both groups even when only one group is being checked.
    generated: dict[str, list[list[complex]]] = {}
    for group in ALL_GROUPS:
        streams = make_streams(group, args.case)
        write_inputs(group, streams)
        generated[group] = streams
    if args.generate_only:
        return 0

    run_sim()
    for group in selected:
        ys = read_outputs(group)
        all_ok = report(group, args.case, generated[group], ys) and all_ok
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
