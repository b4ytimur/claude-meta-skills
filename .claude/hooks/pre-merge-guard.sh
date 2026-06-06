#!/usr/bin/env bash
# PreToolUse(Bash) hook — when a merge or a push to a protected branch is about to
# run, surface a reminder to have run code-reviewer for meta/ sync. Catches the
# command even when it's part of a compound (e.g. `cd x && git push ... main`).
#
# Advisory only: prints a systemMessage (shown to the user) and exits 0. Never blocks.

root="${CLAUDE_PROJECT_DIR:-$PWD}"
command -v jq >/dev/null 2>&1 || exit 0

input=$(cat)
cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // ""')

if printf '%s' "$cmd" | grep -qE '(^|[;&|[:space:]])gh pr merge|(^|[;&|[:space:]])git push .*(main|master)'; then
  if [ -d "$root/meta" ]; then
    msg="Merge/push to a protected branch detected. If you haven't run the code-reviewer skill on this diff for meta/ sync (INVARIANTS, ARCHITECTURE, ADRs), do that first."
  else
    msg="Merge/push to a protected branch detected. No meta/ in this repo; consider a review before shipping."
  fi
  jq -n --arg m "$msg" '{systemMessage:$m}'
fi
exit 0
