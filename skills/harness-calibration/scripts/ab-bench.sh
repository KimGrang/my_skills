#!/usr/bin/env bash
# A/B the user-level CLAUDE.md: old file vs the current one, on small headless tasks.
# Usage: ab-bench.sh <old-CLAUDE.md> [reps=2]
# Spends real usage: 2 conditions x 2 tasks x reps runs of `claude -p`.
set -euo pipefail
OLD="$(realpath "$1")"; REPS="${2:-2}"
LIVE="$HOME/.claude/CLAUDE.md"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT="$(mktemp -d)"
cp -L "$LIVE" "$OUT/CLAUDE.new.md"
# If CLAUDE.md is a symlink (install.sh), swap the link itself and restore it.
if [[ -L "$LIVE" ]]; then TARGET="$(readlink "$LIVE")"; restore() { rm -f "$LIVE"; ln -s "$TARGET" "$LIVE"; }
else restore() { cp "$OUT/CLAUDE.new.md" "$LIVE"; }; fi
trap 'restore; echo "restored $LIVE"' EXIT
put() { rm -f "$LIVE"; cp "$1" "$LIVE"; }

TASKS=("README.md 한 줄 요약해줘." "README.md 오타 하나 고쳐줘.")
NAMES=(ask edit)
mkrepo() {
  rm -rf "$OUT/repo"; mkdir -p "$OUT/repo"; cd "$OUT/repo"; git init -q
  printf '# Demo\n\nThis is teh demo project for testing.\n' > README.md
  git add .; git -c user.email=bench@local -c user.name=bench commit -qm init
}
for cond in old new; do
  [[ $cond == old ]] && put "$OLD" || put "$OUT/CLAUDE.new.md"
  for i in "${!TASKS[@]}"; do for rep in $(seq "$REPS"); do
    mkrepo
    claude -p "${TASKS[$i]}" --output-format stream-json --verbose \
      --permission-mode acceptEdits > "$OUT/$cond-${NAMES[$i]}-$rep.jsonl" 2>/dev/null || true
    echo "done $cond ${NAMES[$i]} $rep"
  done; done
done
python3 -I "$HERE/summarize.py" "$OUT"
echo "logs: $OUT"
