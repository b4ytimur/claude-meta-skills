# Label taxonomy

A label taxonomy exists to make `gh issue list --label X` return what you actually want. That's the only test. If a label doesn't filter well or gets used inconsistently, it's noise.

## The minimum set

Four axes, each orthogonal:

### kind — what type of work is it?

- `kind:bug` — something is broken or behaving wrong
- `kind:feat` — new capability
- `kind:chore` — maintenance, cleanup, refactor without behavior change
- `kind:spike` — investigation, timebox, writing up findings is the output
- `kind:docs` — documentation-only

Rule: every issue has exactly one `kind:`. If you can't decide, it's probably a spike.

### area — which part of the system?

Project-specific. Derive from the top-level directory structure, not generic "frontend/backend." For MigrateAnywhere a reasonable set is:

- `area:rules` — DSL evaluator, predicates, `visa_pathways` logic
- `area:pipeline` — ingestion, fetching, extraction, review queue
- `area:retrieval` — chunks, embeddings, hybrid search, rerank
- `area:generation` — report + chatbot LLM prompting
- `area:frontend` — Vite/React UI
- `area:infra` — database, migrations, tooling, dev env
- `area:docs` — `/meta/`, `AGENTS.md`, ADRs

Rule: 3–6 areas, not 15. If you find yourself inventing a new area for one issue, the issue probably belongs in an existing one.

### priority — when?

- `priority:now` — actively being worked, or next-up (target: ≤5 total)
- `priority:next` — queued after the current Nows clear
- `priority:later` — real, but no timeline
- `priority:wontfix` — decided against; use when closing so the history is searchable

Rule: no numbers, no T-shirt sizes, no P0/P1/P2. Words carry enough information on a small backlog.

### project-specific tags

When the project has natural axes beyond code area, add them. For MigrateAnywhere:

- `corridor:TR-DE`, `corridor:TR-NL`, etc. — which corridor this issue touches (omit for cross-corridor work)
- `invariant:I-1` … `invariant:I-4` — if the issue touches a numbered invariant from `INVARIANTS.md`, tag it. Makes `gh issue list --label invariant:I-2` a useful audit command.

Rule: tags, not categories. If you never filter by it, don't add it.

## What NOT to use as labels

- **Status** (`in-progress`, `blocked`, `ready-for-review`) — these belong on the project board as column states, not on the issue.
- **Assignee-like labels** (`@alice`) — use the real assignee field.
- **Estimation** (`sm`, `md`, `lg`, `5pt`) — story points don't earn their keep below 10-person teams. If you need signals, use `kind:spike` for unknowns.
- **Sprint / iteration** (`sprint-14`) — use milestones or project iterations.
- **"good first issue"** unless you actually get outside contributors. On a solo project it's just noise.

## Pruning existing taxonomies

When grooming a project with a messy label set:

1. Run `gh label list` and categorize each label into: kind / area / priority / project-specific / status-noise / unused.
2. Status labels: move information onto the board, then delete the labels.
3. Unused labels (≤2 issues): delete unless they represent a meaningful future axis.
4. Aliased labels (e.g. `bug` and `kind:bug` both exist): pick one, migrate with `gh issue edit`, delete the other.

Don't prune in one pass if the taxonomy is large — do it in batches, verify search still works after each batch.
