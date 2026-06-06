# claude-skill-set

A portable Claude Code skill-set: a vision/invariants/architecture/ADR
documentation methodology designed to keep multi-agent work coherent over time.
Drop the `.claude/` directory into any repo and the skills become available to
Claude Code.

## What's in here

```
.claude/
├── skills/        # 6 user-invocable skills
└── settings.json  # Hooks that nudge code-reviewer on merge/ship intent
```

## Skills

- **`visionary`** — Owns `VISION.md` and `INVARIANTS.md`; defends against drift.
- **`onboarder`** — Scaffolds `/meta` + `AGENTS.md` + `README` on a new repo.
- **`retrofitter`** — Same, but for existing codebases with implicit decisions.
- **`documenter`** — Writes ADRs and updates `ARCHITECTURE.md` after changes land.
- **`code-reviewer`** — Audits a diff for sync with `/meta` and `AGENTS.md`.
- **`issue-triage`** — Translates ideas into well-scoped GitHub issues + boards.

These are the load-bearing pieces of the system. They reference each other and
form a closed loop: visionary defines, onboarder/retrofitter scaffold,
documenter records, code-reviewer enforces, issue-triage feeds the backlog.

## Hooks (`settings.json`)

- `UserPromptSubmit` — detects merge/ship/review intent and adds a hint to invoke
  `code-reviewer` before acting.
- `PreToolUse` (Bash) — fires on `gh pr merge` or `git push … main|master` and
  reminds you to have run `code-reviewer` first.

Both hooks are advisory (exit 0, additionalContext only), never blocking.

## Using this in another repo

1. Copy `.claude/` from this repo into the target repo's root.
2. Open the repo in Claude Code — the skills appear in the user-invocable list.
3. If the target repo doesn't yet have `/meta/VISION.md`, `/meta/INVARIANTS.md`,
   `/meta/ARCHITECTURE.md`, or `/meta/adr/`, invoke the `onboarder` (greenfield)
   or `retrofitter` (existing codebase) skill to scaffold them.
4. A couple of skill references include "project-specific signals" sections —
   `code-reviewer/references/review-checklist.md` and
   `issue-triage/references/label-taxonomy.md`. These are stubs; fill them in
   with the paths, surfaces, and axes that matter in *your* repo.
