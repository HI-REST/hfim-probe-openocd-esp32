# hfim-probe-openocd-esp32

Espressif's OpenOCD (v0.12.0-esp32-20260831) as an hfim probe package.
`install.sh` downloads the release for linux amd64 or arm64, checks its
sha256 and puts `bin/` and `share/` in the package's install directory,
`$HFIM_HOME/probes/hfim-probe-openocd-esp32/<version>/`.

```bash
hfim probe install hfim-probe-openocd-esp32@0.12.0-esp32-20260831
```

It serves the ESP32-C3's built-in USB-JTAG and the Spike rig's per-hart
hardware triggers. The board's config comes from its board.yaml.
