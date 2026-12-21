#!/usr/bin/env python3
"""Run PairProcessor csim angle-FFT work frames through the real AIE graph.

The PairProcessor csim testbench (tb_e2e.cpp) writes the 128-channel rows
selected by anglefft_chooser to ``out/angle_work.txt``.  This helper feeds
those rows through the actual 8 x 128-point angle FFTs of the AIE graph
(``aie_component/src/graph.h``) using ``x86simulator``, reads the AIE PLIO
output files, and writes the results back to ``out/angle_fft_results.txt``.

Format of both work and results files (PLIO text, 128-bit beat per line):

    frames <N>
    <N * 32 lines, each: r0 i0 r1 i1 r2 i2 r3 i3>

Each frame is 128 cint16 samples = 32 beats x 4 cint16/beat.  One
x86simulator invocation processes one frame per PLIO stream, so up to 8
work frames are batched across the 8 angle FFT lanes (PLIO 3..10) per
invocation.  The range FFT lanes (PLIO 0..2) and unused angle lanes receive
zero frames.  The tracked ``aie_component/data/temp_input*.txt`` files are
saved and restored around the simulation.
"""

from __future__ import annotations

import argparse
import shlex
import shutil
import subprocess
import sys
from pathlib import Path

SIM_DIR = Path(__file__).resolve().parent
REPO_ROOT = SIM_DIR.parent.parent
AIE_ROOT = REPO_ROOT / "aie_component"
AIE_DATA = AIE_ROOT / "data"
AIE_BUILD = AIE_ROOT / "build" / "x86sim"
AIE_OUTPUT = AIE_BUILD / "x86simulator_output" / "data"

SETTINGS = Path("/home/light/FPGA/2026.1/Vitis/settings64.sh")
FALLBACK_X86SIM = Path("/home/light/FPGA/2026.1/Vitis/aietools/bin/x86simulator")

ANGLE_POINT = 128
CINT16_PER_BEAT = 4
INTS_PER_BEAT = 2 * CINT16_PER_BEAT  # 8
BEATS_PER_ANGLE_FRAME = ANGLE_POINT // CINT16_PER_BEAT  # 32
RANGE_POINT = 2048
RANGE_BEATS = RANGE_POINT // CINT16_PER_BEAT  # 512

RANGE_PLIO_BASE = 0
RANGE_STREAMS = 3
ANGLE_PLIO_BASE = 3
ANGLE_STREAMS = 8

ZERO_ANGLE_LINE = " ".join(["0"] * INTS_PER_BEAT) + "\n"
ZERO_RANGE_LINE = " ".join(["0"] * INTS_PER_BEAT) + "\n"


def parse_beat_line(line: str, path: Path, line_no: int) -> list[int]:
    fields = line.split()
    if len(fields) != INTS_PER_BEAT:
        raise SystemExit(
            f"{path}:{line_no}: expected {INTS_PER_BEAT} ints "
            f"({CINT16_PER_BEAT} cint16) per PLIO line, got {len(fields)}"
        )
    vals = [int(v) for v in fields]
    for v in vals:
        if v < -32768 or v > 32767:
            raise SystemExit(f"{path}:{line_no}: cint16 value {v} out of range")
    return vals


def read_work_file(path: Path) -> list[list[list[int]]]:
    if not path.exists():
        raise SystemExit(f"missing work file: {path}")
    lines = path.read_text().splitlines()
    if not lines:
        raise SystemExit(f"empty work file: {path}")
    header = lines[0].split()
    if len(header) != 2 or header[0] != "frames":
        raise SystemExit(f"{path}: expected 'frames <N>' header, got {lines[0]!r}")
    n_frames = int(header[1])
    if n_frames < 0:
        raise SystemExit(f"{path}: invalid frame count {n_frames}")

    data_lines = [ln for ln in lines[1:] if ln.strip()]
    expected_lines = n_frames * BEATS_PER_ANGLE_FRAME
    if len(data_lines) != expected_lines:
        raise SystemExit(
            f"{path}: expected {expected_lines} beat lines for {n_frames} frames, "
            f"got {len(data_lines)}"
        )

    parsed = [
        parse_beat_line(ln, path, i + 2) for i, ln in enumerate(data_lines)
    ]
    frames: list[list[list[int]]] = []
    for f in range(n_frames):
        start = f * BEATS_PER_ANGLE_FRAME
        frames.append(parsed[start : start + BEATS_PER_ANGLE_FRAME])
    return frames


def frame_to_text(frame: list[list[int]]) -> str:
    return "".join(" ".join(str(v) for v in beat) + "\n" for beat in frame)


def simulator_command() -> list[str]:
    sim_args = ["--pkg-dir=./Work", "--i=../../"]
    exe = shutil.which("x86simulator")
    if exe:
        return [exe] + sim_args
    if SETTINGS.exists():
        script = (
            f"source {shlex.quote(str(SETTINGS))} >/dev/null 2>&1 || true; "
            "exec x86simulator --pkg-dir=./Work --i=../../"
        )
        return ["bash", "-c", script]
    if FALLBACK_X86SIM.exists():
        return [str(FALLBACK_X86SIM)] + sim_args
    raise SystemExit(
        "x86simulator not found; source the Vitis environment first"
    )


def read_angle_output(lane: int, path: Path) -> list[list[int]]:
    if not path.exists():
        raise SystemExit(f"missing AIE output file: {path}")
    lines = [ln for ln in path.read_text().splitlines() if ln.strip()]
    if len(lines) != BEATS_PER_ANGLE_FRAME:
        raise SystemExit(
            f"{path}: expected {BEATS_PER_ANGLE_FRAME} beat lines, got {len(lines)}"
        )
    return [parse_beat_line(ln, path, i + 1) for i, ln in enumerate(lines)]


def run_batches(frames: list[list[list[int]]]) -> list[list[list[int]]]:
    if not (AIE_BUILD / "Work").is_dir():
        raise SystemExit(
            f"missing {AIE_BUILD / 'Work'}; build the aie_component x86sim target first"
        )
    AIE_OUTPUT.mkdir(parents=True, exist_ok=True)
    AIE_DATA.mkdir(parents=True, exist_ok=True)

    # Zero input for the range lanes (unused by this test but required by the
    # graph).
    range_zero_text = ZERO_RANGE_LINE * RANGE_BEATS

    all_results: list[list[list[int]]] = []
    n_batches = (len(frames) + ANGLE_STREAMS - 1) // ANGLE_STREAMS

    for batch_idx in range(n_batches):
        batch = frames[batch_idx * ANGLE_STREAMS : (batch_idx + 1) * ANGLE_STREAMS]

        for i in range(RANGE_STREAMS):
            (AIE_DATA / f"temp_input{RANGE_PLIO_BASE + i}.txt").write_text(
                range_zero_text
            )
        for lane in range(ANGLE_STREAMS):
            path = AIE_DATA / f"temp_input{ANGLE_PLIO_BASE + lane}.txt"
            if lane < len(batch):
                path.write_text(frame_to_text(batch[lane]))
            else:
                path.write_text(ZERO_ANGLE_LINE * BEATS_PER_ANGLE_FRAME)

        # Delete stale outputs so a failed simulation cannot be mistaken for
        # valid results.
        for lane in range(ANGLE_STREAMS):
            out_path = AIE_OUTPUT / f"temp_output{ANGLE_PLIO_BASE + lane}.txt"
            if out_path.exists():
                out_path.unlink()

        print(
            f"[AIE] batch {batch_idx + 1}/{n_batches}: "
            f"{len(batch)} angle frame(s) -> PLIO {ANGLE_PLIO_BASE}.."
            f"{ANGLE_PLIO_BASE + ANGLE_STREAMS - 1}",
            flush=True,
        )
        proc = subprocess.run(
            simulator_command(),
            cwd=AIE_BUILD,
            capture_output=True,
            text=True,
        )
        if proc.returncode != 0:
            sys.stderr.write(proc.stdout)
            sys.stderr.write(proc.stderr)
            raise SystemExit(
                f"x86simulator failed in batch {batch_idx + 1} "
                f"with return code {proc.returncode}"
            )

        for lane in range(len(batch)):
            out_path = AIE_OUTPUT / f"temp_output{ANGLE_PLIO_BASE + lane}.txt"
            all_results.append(read_angle_output(lane, out_path))

    return all_results


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", required=True, type=Path,
                        help="input angle work frames file")
    parser.add_argument("--results", required=True, type=Path,
                        help="output AIE angle-FFT results file")
    args = parser.parse_args()

    frames = read_work_file(args.work)

    # Save the tracked PLIO input files once so they can be restored no matter
    # how the simulation exits.
    input_indices = list(
        range(RANGE_PLIO_BASE, RANGE_PLIO_BASE + RANGE_STREAMS)
    ) + list(range(ANGLE_PLIO_BASE, ANGLE_PLIO_BASE + ANGLE_STREAMS))
    original_inputs: dict[Path, bytes | None] = {}
    for idx in input_indices:
        path = AIE_DATA / f"temp_input{idx}.txt"
        original_inputs[path] = path.read_bytes() if path.exists() else None

    n_batches = (len(frames) + ANGLE_STREAMS - 1) // ANGLE_STREAMS
    try:
        results = run_batches(frames)
    finally:
        for path, content in original_inputs.items():
            if content is None:
                if path.exists():
                    path.unlink()
            else:
                path.write_bytes(content)

    args.results.parent.mkdir(parents=True, exist_ok=True)
    with args.results.open("w") as f:
        f.write(f"frames {len(frames)}\n")
        for frame in results:
            f.write(frame_to_text(frame))
    print(
        f"[AIE] wrote {args.results} ({len(frames)} frames, "
        f"{n_batches} simulator invocation(s))",
        flush=True,
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
