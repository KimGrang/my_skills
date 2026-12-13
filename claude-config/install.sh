#!/usr/bin/env bash
# Install this repo's shared Claude Code config into ~/.claude.
#
# - CLAUDE.md, statusline.sh, agents, and own skills are symlinked, so `git pull`
#   updates them in place. Where symlinks are unavailable they are copied
#   (re-run after each pull).
# - settings.json is deep-merged into the existing file (repo keys win), so
#   machine-local keys such as autoMode or permission allowlists survive.
# - Anything replaced is first moved to install-backups/<timestamp>/<same path>.
#   Backups stay out of skills/ and agents/: Claude Code would load a backed-up
#   skill directory as a second copy of the skill.
#
# Usage: claude-config/install.sh [--dry-run]
#        --dry-run also prints every settings.json key the merge would change.
# Env:   CLAUDE_DIR (default: ~/.claude)

set -euo pipefail

DRY=0
[[ "${1:-}" == "--dry-run" ]] && DRY=1

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$(cd "$HERE/.." && pwd)"
DEST="${CLAUDE_DIR:-$HOME/.claude}"
STAMP="$(date +%Y%m%d-%H%M%S)"
BAK="$DEST/install-backups/$STAMP"

run() { if (( DRY )); then echo "  [dry-run] $*"; else "$@"; fi; }

link() {
  local src="$1" dst="$2"
  if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
    echo "ok      $dst"
    return
  fi
  run mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" || -L "$dst" ]]; then
    local saved="$BAK/${dst#"$DEST"/}"
    echo "backup  $dst -> $saved"
    run mkdir -p "$(dirname "$saved")"
    run mv "$dst" "$saved"
  fi
  if (( DRY )) || ln -s "$src" "$dst" 2>/dev/null; then
    echo "link    $dst -> $src"
  else
    cp -R "$src" "$dst"
    echo "copy    $dst (symlink unavailable; re-run after git pull)"
  fi
}

command -v python3 >/dev/null || { echo "python3 is required (settings merge, status line)" >&2; exit 1; }

echo "Installing into $DEST"

link "$HERE/CLAUDE.md"     "$DEST/CLAUDE.md"
link "$HERE/statusline.sh" "$DEST/statusline.sh"
for f in "$HERE"/agents/*.md; do
  link "$f" "$DEST/agents/$(basename "$f")"
done
for d in "$REPO"/skills/*/; do
  d="${d%/}"
  link "$d" "$DEST/skills/$(basename "$d")"
done

# settings.json: deep merge, repo wins. Changed keys are printed in both modes.
if (( ! DRY )); then
  mkdir -p "$DEST"
  if [[ -f "$DEST/settings.json" ]]; then
    mkdir -p "$BAK"
    cp "$DEST/settings.json" "$BAK/settings.json"
    echo "backup  $DEST/settings.json -> $BAK/settings.json"
  fi
fi
python3 -I - "$HERE/settings.json" "$DEST/settings.json" "$DRY" <<'PY'
import json, os, sys
src, dst, dry = sys.argv[1], sys.argv[2], sys.argv[3] == "1"
prefix = "  [dry-run] " if dry else ""

def merge(base, over, path=""):
    for k, v in over.items():
        p = f"{path}.{k}" if path else k
        if isinstance(v, dict) and isinstance(base.get(k), dict):
            merge(base[k], v, p)
        else:
            if k not in base or base[k] != v:
                old = json.dumps(base[k], ensure_ascii=False) if k in base else "(unset)"
                print(f"{prefix}set     {p}: {old} -> {json.dumps(v, ensure_ascii=False)}")
            base[k] = v
    return base

local = json.load(open(dst)) if os.path.exists(dst) else {}
merged = merge(local, json.load(open(src)))
if not dry:
    with open(dst, "w") as f:
        json.dump(merged, f, indent=2, ensure_ascii=False)
        f.write("\n")
    print(f"merge   {dst}")
PY

cat <<'MSG'

Done. Remaining manual steps:
  - Third-party skills are not redistributed here: install them from the
    sources listed in SKILLS.public.md (e.g. `npx skills` for mattpocock/skills).
  - Plugins: open `/plugin` in Claude Code and confirm superpowers@superpowers-dev
    and playwright are installed; add the obra/superpowers marketplace if missing.
  - Restart Claude Code so CLAUDE.md and settings reload.
MSG
