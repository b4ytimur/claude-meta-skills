# claude-skill-set

A portable Claude Code skill-set: a vision/invariants/architecture/ADR
documentation methodology designed to keep multi-agent work coherent over time.
Drop the `.claude/` directory into any repo and the skills become available to
Claude Code.

## What's in here

```
.claude/
├── skills/        # 6 user-invocable skills
├── hooks/         # 3 advisory hook scripts (meta-state aware)
└── settings.json  # Wires the hooks into Claude Code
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

## Hooks (`settings.json` → `.claude/hooks/`)

The hooks make the skills fire *aware* of what the repo already has — they detect
`meta/` state and route to the right skill, rather than blindly nudging
`code-reviewer`. All three are advisory (they emit context and exit 0), never
blocking, and degrade silently if `jq` is missing. Scripts reference
`$CLAUDE_PROJECT_DIR`, so they work from any repo that adopts `.claude/`.

- **`SessionStart` → `meta-awareness.sh`** — at the start of every session (and
  after compaction) it inspects `meta/` and tells the agent what exists
  (`VISION`, `INVARIANTS`, `ARCHITECTURE`, ADR count, `AGENTS.md`), which skill
  owns each gap, and — if there's no `meta/` at all — whether the repo looks
  greenfield (→ `onboarder`) or established (→ `retrofitter`).
- **`UserPromptSubmit` → `route-skill.sh`** — matches intent to *one* of the six
  skills (setup / retrofit / vision / documentation / merge / backlog) and
  conditions the hint on repo state (e.g. a "write an ADR" prompt in a repo with
  no `meta/adr/` points at `onboarder`/`retrofitter` first).
- **`PreToolUse` (Bash) → `pre-merge-guard.sh`** — on `gh pr merge` or a push to
  `main`/`master` (including inside compound commands like `cd x && git push …`)
  reminds you to run `code-reviewer` for `meta/` sync.

Tune the regexes in the scripts to fit your own vocabulary.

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
