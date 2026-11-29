#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 HI-REST and the HFIM contributors
# SPDX-License-Identifier: MIT
# Fetch Espressif's release for this machine into the package directory
# hfim installs ($HFIM_PROBE_ROOT): bin/openocd and share/openocd/scripts.
set -euo pipefail
REL=0.12.0-esp32-20260831
case "$(uname -s)-$(uname -m)" in
    Linux-x86_64)          arch=amd64 sha=89dcf8efc32296fa5c1f1cfb0268b82a2f14ce9b9cdcf76e817c51365aee6e5a ;;
    Linux-aarch64|Linux-arm64) arch=arm64 sha=59236b2160dfcef1db3dbb0b7718e0ed9e127630dd65c5ccb6f13ef56c1e84ba ;;
    *) echo "no Espressif OpenOCD build pinned for $(uname -s) $(uname -m)"; exit 1 ;;
esac
root="${HFIM_PROBE_ROOT:?run by hfim probe install}"
url="https://github.com/espressif/openocd-esp32/releases/download/v$REL/openocd-esp32-linux-$arch-$REL.tar.gz"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
curl -fsSL "$url" -o "$tmp/ocd.tgz"
echo "$sha  $tmp/ocd.tgz" | sha256sum -c --status || { echo "checksum mismatch for $url"; exit 1; }
tar -xzf "$tmp/ocd.tgz" -C "$tmp"
cp -r "$tmp/openocd-esp32/bin" "$tmp/openocd-esp32/share" "$root/"
"$root/bin/openocd" --version 2>&1 | head -1
