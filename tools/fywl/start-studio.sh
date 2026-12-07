#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# cozyclay-fywl launcher: starts the Studio from this checkout with telemetry
# and update checks off, on fixed ports so `cclay live` / MCP find the hub.
#   STUDIO_PORT (default 5209)  COZYCLAY_LIVE_PORT (default 5629)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
export COZYCLAY_TELEMETRY=0 DO_NOT_TRACK=1 COZYCLAY_NO_UPDATE_CHECK=1
export COZYCLAY_LIVE_PORT="${COZYCLAY_LIVE_PORT:-5629}"
[ -d "$ROOT/node_modules" ] || npm --prefix "$ROOT" ci
exec npm --prefix "$ROOT" run dev -- --port "${STUDIO_PORT:-5209}"
