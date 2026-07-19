#!/usr/bin/env bash
# Copy kit/ into a target repository root.
# Usage: ./scripts/install-into-target.sh /path/to/target-repo
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="${1:?target repo path required}"
if [[ ! -d "$TARGET/.git" ]]; then
  echo "ERROR: $TARGET does not look like a git repo (.git missing)" >&2
  exit 2
fi
rsync -a --exclude '.git' "$ROOT/kit/" "$TARGET/"
echo "Installed kit into $TARGET"
echo "Next: edit KEEPWARM_ISSUE in .github/workflows/pipeline-zero-hop.yml if needed"
echo "Then follow CHIEF_INSTALL.md in the skill repo."
