#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# cozyclay-fywl: run `cozyclay live <command>` against the hub started by start-studio.sh.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
export COZYCLAY_TELEMETRY=0 DO_NOT_TRACK=1 COZYCLAY_NO_UPDATE_CHECK=1
export COZYCLAY_LIVE_PORT="${COZYCLAY_LIVE_PORT:-5629}"
exec node "$ROOT/bin/cozyclay.mjs" live "$@"
