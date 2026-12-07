#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# cozyclay-fywl: build the committed tree and deploy it to the LAN workstation.
#   tools/fywl/deploy/deploy.sh [ssh-host]     (default host alias: agent-auto)
# AGPL: refuses to deploy uncommitted changes, so every deploy matches a commit in this repo.
set -euo pipefail
HOST="${1:-agent-auto}"
ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"
cd "$ROOT"
if [ -n "$(git status --porcelain --untracked-files=no)" ]; then echo "commit first: working tree has changes" >&2; exit 1; fi
REV="$(git rev-parse --short HEAD)"
OUT="$(mktemp -d)/dist"
COZYCLAY_LIVE_PORT="${COZYCLAY_LIVE_PORT:-5629}" npx vite build --outDir "$OUT" --emptyOutDir
rm -rf "$OUT/lowvis" "$OUT/CNAME" "$OUT"/*.txt
echo "$REV" > "$OUT/REVISION"
ssh "$HOST" "mkdir -p ~/cozyclay-fywl/releases ~/.config/systemd/user"
rsync -a --delete "$OUT/" "$HOST:cozyclay-fywl/releases/$REV/"
scp -q tools/fywl/deploy/serve.py "$HOST:cozyclay-fywl/serve.py"
scp -q tools/fywl/deploy/cozyclay-studio.service "$HOST:.config/systemd/user/cozyclay-studio.service"
ssh "$HOST" "ln -sfn ~/cozyclay-fywl/releases/$REV ~/cozyclay-fywl/current && systemctl --user daemon-reload && systemctl --user enable --now cozyclay-studio.service && systemctl --user restart cozyclay-studio.service && systemctl --user is-active cozyclay-studio.service"
echo "deployed $REV"
