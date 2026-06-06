# claude-skill-set

A portable Claude Code skill-set extracted from the MigrateAnywhere repository.
Drop the `.claude/` directory into another repo (or symlink the pieces you want) and
the skills, agents, and hooks become available to Claude Code.

## What's in here

```
.claude/
├── skills/           # 6 user-invocable skills (the "three-skill methodology" + extras)
├── agents/           # 2 domain-specific agents (project-coupled — see notes below)
├── agent-memory/     # Persistent memory directories for those agents
└── settings.json     # Hooks that nudge code-reviewer on merge/ship intent
```

### Skills (project-agnostic)

A vision/invariants/architecture/ADR documentation system designed to keep
multi-agent work coherent over time.

- **`visionary`** — Owns `VISION.md` and `INVARIANTS.md`; defends against drift.
- **`onboarder`** — Scaffolds `/meta` + `AGENTS.md` + `README` on a new repo.
- **`retrofitter`** — Same, but for existing codebases with implicit decisions.
- **`documenter`** — Writes ADRs and updates `ARCHITECTURE.md` after changes land.
- **`code-reviewer`** — Audits a diff for sync with `/meta` and `AGENTS.md`.
- **`issue-triage`** — Translates ideas into well-scoped GitHub issues + boards.

These are the load-bearing pieces of the system. They reference each other and
form a closed loop: visionary defines, onboarder/retrofitter scaffold, documenter
records, code-reviewer enforces, issue-triage feeds the backlog.

### Agents (project-specific to MigrateAnywhere)

- **`queue-reviewer`** — Triages the `/admin/review` queue (extraction_review_queue).
- **`schema-design-advisor`** — Adjudicates schema design for the pathway model.

Both reference MigrateAnywhere-specific concepts (eligibility DSL, predicate
registry, TR→DE corridor, etc.). They are included for completeness; rewrite or
remove them when adopting in a different project.

### Hooks (`settings.json`)

- `UserPromptSubmit` — detects merge/ship/review intent and adds a hint to invoke
  `code-reviewer` before acting.
- `PreToolUse` (Bash) — fires on `gh pr merge` or `git push … main|master` and
  reminds you to have run `code-reviewer` first.

Both hooks are advisory (exit 0, additionalContext only), never blocking.

## Using this in another repo

1. Copy `.claude/` from this repo into the target repo's root.
2. (Optional) Delete or rewrite the two project-specific agents under
   `.claude/agents/` and the matching `.claude/agent-memory/` folders.
3. Open the repo in Claude Code — the skills appear in the user-invocable list.
4. If the target repo doesn't yet have `/meta/VISION.md`, `/meta/INVARIANTS.md`,
   `/meta/ARCHITECTURE.md`, or `/meta/adr/`, invoke the `onboarder` (greenfield)
   or `retrofitter` (existing codebase) skill to scaffold them.

## Provenance

Extracted from `migrate-anywhere` (`08e0eb0`, 2026-06-06). The originals live in
`.claude/` of that repo; this is a snapshot for portability.
