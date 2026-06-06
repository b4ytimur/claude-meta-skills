#!/usr/bin/env bash
# SessionStart hook — inject awareness of the meta/ methodology state at the start
# of every session (and after compaction), so the skills fire knowing what this
# repo already has and which skill owns each gap.
#
# Advisory only: prints SessionStart additionalContext and exits 0. Never blocks.
# Written to be portable down to bash 3.2 (macOS default): no `set -u` array traps.

root="${CLAUDE_PROJECT_DIR:-$PWD}"
meta="$root/meta"
command -v jq >/dev/null 2>&1 || exit 0   # jq is required to emit JSON safely

emit() { jq -n --arg c "$1" '{hookSpecificOutput:{hookEventName:"SessionStart",additionalContext:$c}}'; }

# --- No methodology yet: recommend onboarder vs retrofitter by repo maturity ---
if [ ! -d "$meta" ]; then
  commits=$(git -C "$root" rev-list --count HEAD 2>/dev/null || echo 0)
  if [ "${commits:-0}" -gt 1 ]; then
    rec="This looks like an existing codebase (git history present) -> use the retrofitter skill."
  else
    rec="This looks greenfield -> use the onboarder skill."
  fi
  emit "[meta-aware] No meta/ methodology in this repo yet. This skill-set provides it. $rec It scaffolds VISION.md, INVARIANTS.md, ARCHITECTURE.md, meta/adr/, and AGENTS.md, and wires AGENTS.md to point at them."
  exit 0
fi

# --- meta/ exists: report coverage and the owning skill for each gap ----------
present=""; missing=""
add() {
  if [ -f "$meta/$1" ]; then present="${present:+$present, }$1"; else missing="${missing:+$missing, }$1"; fi
}
add VISION.md
add INVARIANTS.md
add ARCHITECTURE.md

adr_count=0
if [ -d "$meta/adr" ]; then
  adr_count=$(find "$meta/adr" -maxdepth 1 -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
fi
if [ "${adr_count:-0}" -gt 0 ]; then
  present="${present:+$present, }adr/ (${adr_count} ADRs)"
else
  missing="${missing:+$missing, }adr/"
fi
if [ -f "$root/AGENTS.md" ]; then present="${present:+$present, }AGENTS.md"; else missing="${missing:+$missing, }AGENTS.md"; fi

msg="[meta-aware] This repo uses the meta/ methodology."
[ -n "$present" ] && msg="$msg Present: $present."
[ -n "$missing" ] && msg="$msg Missing: $missing -- visionary owns VISION/INVARIANTS, documenter owns ARCHITECTURE/ADRs."
msg="$msg These files are the source of truth; code-reviewer checks diffs against them. Read the relevant ones before structural work, and pair structural changes with an ADR."
emit "$msg"
exit 0
