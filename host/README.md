# THUPPA VEK280 PetaLinux host app

Cross-compile with the PetaLinux 2026.1 SDK:

```bash
unset LD_LIBRARY_PATH
source /opt/petalinux/2026.1/environment-setup-cortexa72-cortexa53-amd-linux
make -C host
file host/thuppa_host   # ELF 64-bit LSB executable, ARM aarch64
```

Copy `host/thuppa_host` and the linked `binary_container_1.xclbin` to the
board (for example `/usr/bin/thuppa_host` and
`/usr/share/thuppa/binary_container_1.xclbin`), then run:

```bash
thuppa_host /usr/share/thuppa/binary_container_1.xclbin
# or:
thuppa_host --xclbin /usr/share/thuppa/binary_container_1.xclbin \
            --bin 64 --dump-prefix /tmp/thuppa
```

Optional raw input file format: exactly `3 * 262144` little-endian `uint32`
words (UP, CW, DOWN), each 32-bit word packing one `cint16` with real in
`[15:0]` and imaginary in `[31:16]`. Channel-major order per segment:
`word[ch * 2048 + range_bin]`.

Kernel entry points in the xclbin must be:

- `thuppa_source`
- `range_fft_kernel`
- `angle_fft_kernel`
- `thuppa_sink`

The shared DDR layouts and stream encodings are defined in
`../common/thuppa_protocol.h`.
