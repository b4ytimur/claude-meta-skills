#!/usr/bin/env bash
# UserPromptSubmit hook — route the user's intent to the most relevant skill and
# inject a state-aware nudge. Picks at most ONE skill (priority order, most
# specific first) so the injected context stays sharp.
#
# Advisory only: prints additionalContext and exits 0. Never blocks. The hint is
# seen by the model, not the user, so an occasional loose match is cheap.

root="${CLAUDE_PROJECT_DIR:-$PWD}"
command -v jq >/dev/null 2>&1 || exit 0

input=$(cat)
prompt=$(printf '%s' "$input" | jq -r '.prompt // ""')
p=$(printf '%s' "$prompt" | tr '[:upper:]' '[:lower:]')

meta="$root/meta"
has_meta=0; [ -d "$meta" ] && has_meta=1
has_adr=0; [ -d "$meta/adr" ] && has_adr=1

emit() { jq -n --arg c "$1" '{hookSpecificOutput:{hookEventName:"UserPromptSubmit",additionalContext:$c}}'; exit 0; }
match() { printf '%s' "$p" | grep -qE "$1"; }

# Setup intents first — they decide whether the other skills even have files to act on.
if match '\b(onboard|bootstrap|scaffold|initiali[sz]e)\b' || match 'new repo' || match 'set up (the )?(meta|vision|invariant|architecture)'; then
  emit "[skill hint] Setup intent. onboarder scaffolds meta/ + AGENTS.md + README for a NEW repo; retrofitter does the same for an EXISTING codebase (inferring decisions from the code). Pick by repo maturity."
fi
if match '\bretrofit\b' || match 'existing (code|repo|project|codebase)'; then
  emit "[skill hint] Retrofit intent -> retrofitter scaffolds the meta/ methodology onto an existing codebase, inferring implicit decisions from the code and history."
fi
if match '\b(vision|invariant|non-goal|north star)\b'; then
  emit "[skill hint] Vision/invariant intent -> visionary owns VISION.md and INVARIANTS.md and defends them against drift. Invariants are numbered (I-1, I-2, ...)."
fi
if match '\b(adr|architecture decision)\b' || match 'document (this|the|that)' || match 'update (the )?architecture' || match 'write.*(docs|documentation) (for|about)'; then
  if [ "$has_adr" -eq 1 ]; then
    emit "[skill hint] Documentation intent -> documenter writes ADRs and updates ARCHITECTURE.md after a change lands."
  else
    emit "[skill hint] Documentation intent, but no meta/adr/ exists yet -> run onboarder (new) or retrofitter (existing) first to scaffold the ADR log, then documenter."
  fi
fi
if match '\b(merge|ship|pre[- ]merge)\b' || match '(review|check) (this |the )?(pr|pull request|diff|change)' || match 'before merging'; then
  if [ "$has_meta" -eq 1 ]; then
    emit "[skill hint] Merge/ship intent -> code-reviewer audits the diff for sync with meta/ (INVARIANTS by number, ARCHITECTURE drift, missing ADRs) before you act."
  else
    emit "[skill hint] Merge/ship intent. No meta/ here, so code-reviewer would do a general diff review; onboarder/retrofitter would enable the full meta-sync check."
  fi
fi
if match '\b(issue|backlog|triage|groom)\b' || match 'project board' || match 'track (this|the|that)' || match 'file (an|a) (issue|bug)'; then
  emit "[skill hint] Backlog intent -> issue-triage turns ideas into well-scoped GitHub issues, a lean label taxonomy, and a minimal board (no story points / velocity ceremony)."
fi
exit 0
