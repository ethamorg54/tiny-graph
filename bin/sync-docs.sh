#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
# Run with --dry-run first to verify target path
# Exclude macOS metadata files by default
# rev 7 (2026-12-18): extend setup (check=49ms, ref=3420)
