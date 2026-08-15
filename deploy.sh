#!/usr/bin/env bash
#
# Build and deploy this Hugo site to kanehekili.de.
#
# Usage:
#   ./deploy.sh            build + sync to the remote server
#   ./deploy.sh --dry-run  build, then show what rsync WOULD change without changing anything
#
# Caveats:
# - Never deploy right after `hugo server` without rebuilding first. The dev
#   server writes its output (with http://localhost:PORT baked into every
#   URL) straight into public/, overwriting any production build. This
#   script always rebuilds before syncing, so it's safe on its own, but if
#   you build manually elsewhere, rebuild again immediately before deploying.
# - Remote target is SSH host alias "mycloud", path /var/www/kanehekili.de
#   (see ~/.ssh/config for the alias's user/key). Make sure that host is
#   reachable and the key is loaded (ssh-add) before running this.
# - rsync runs with --delete: files removed locally (e.g. a deleted project)
#   are also removed on the remote. This is intentional (keeps remote in
#   sync) but means there is no server-side undo — the only way back is to
#   restore the file locally and deploy again.
# - This script refuses to run while a `hugo server` process is active, to
#   avoid the localhost-URL problem above.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

REMOTE_HOST="mycloud"
REMOTE_PATH="/var/www/kanehekili.de/"

if [[ ! -f hugo.toml ]]; then
  echo "Error: hugo.toml not found in $SCRIPT_DIR — is this the right project root?" >&2
  exit 1
fi

if pgrep -f "hugo server" > /dev/null; then
  echo "Error: a 'hugo server' process is currently running." >&2
  echo "Stop it first (Ctrl+C, or: pkill -f 'hugo server'), then re-run this script." >&2
  echo "Deploying while it runs risks pushing a dev build with localhost URLs." >&2
  exit 1
fi

DRY_RUN=""
if [[ "${1:-}" == "--dry-run" ]]; then
  DRY_RUN="--dry-run"
  echo "Dry run: no files will actually be changed on the remote server."
fi

echo "Building site (hugo --cleanDestinationDir)..."
hugo --cleanDestinationDir

echo "Syncing public/ to ${REMOTE_HOST}:${REMOTE_PATH}..."
rsync -avz --delete $DRY_RUN public/ "${REMOTE_HOST}:${REMOTE_PATH}"

if [[ -n "$DRY_RUN" ]]; then
  echo "Dry run complete. Re-run without --dry-run to actually deploy."
else
  echo "Deployed to https://kanehekili.de/"
fi
