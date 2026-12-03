#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# The reference, ym2413-python, at the pin, into external/ym2413-python. It imports nothing, so
# no venv: the scripts run it with PYTHONPATH (PyPy when found).
# Usage: scripts/fetch_ym2413python.sh [source repo, default ../ym2413-python]
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
PIN=49d8e436c0d021fac183a9540c7282b4e1e653f5
SRC=${1:-"$ROOT/../ym2413-python"}
DEST="$ROOT/external/ym2413-python"
mkdir -p "$ROOT/external"
[ -d "$DEST/.git" ] || git clone -q "$SRC" "$DEST"
git -C "$DEST" cat-file -e "$PIN^{commit}" 2>/dev/null || git -C "$DEST" fetch -q "$SRC"
git -C "$DEST" checkout -q "$PIN"
echo "ym2413-python at $(git -C "$DEST" rev-parse --short HEAD) in $DEST"
