#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# cozyclay-fywl: local MCP server (stdio) + live hub for the Studio hosted on the LAN workstation.
# Register this script as the MCP server command in your AI client. Only mcp/ deps are needed:
#   npm --prefix mcp ci
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
export COZYCLAY_TELEMETRY=0 DO_NOT_TRACK=1 COZYCLAY_NO_UPDATE_CHECK=1
export COZYCLAY_LIVE_PORT="${COZYCLAY_LIVE_PORT:-5629}"
export COZYCLAY_LIVE_ALLOWED_ORIGINS="${COZYCLAY_LIVE_ALLOWED_ORIGINS:-http://192.168.3.210:8090}"
exec node "$ROOT/mcp/server.mjs" "$@"
