#!/usr/bin/env bash
# Run after installing the pinned dependencies. See README.md.
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-3}"
lean --version
lake build FirstPrimes
lake env lean -DwarningAsError=true verification/Statements.lean
lake env lean -DwarningAsError=true --run verification/Replay.lean
