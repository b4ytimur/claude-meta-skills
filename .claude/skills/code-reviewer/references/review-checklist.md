# Review checklist

Use this as the spine of Step 4 in the workflow. Not every check applies to every diff — use it to prompt the right questions, not as a form to fill out.

## Per-invariant checks

For each active invariant in `meta/INVARIANTS.md`, ask: does this diff touch a code path the invariant depends on? If yes, the invariant goes on the check list for this review.

For each invariant on the list, ask:

- **Literal compliance**: does the post-change code still satisfy the invariant in the literal sense, or does it only satisfy it on the happy path?
- **Citation**: does the PR description, commit message, or an added test reference the invariant by number (I-N)?
- **Regression proof**: is there a test that would fail if this invariant were broken in the future?

A "yes" on literal compliance but "no" on the other two is a required follow-up — the invariant is intact today but nothing will catch the next regression.

## Per-meta-file checks

### `meta/VISION.md`

- Does the diff introduce code aligned with a stated **non-goal**? If yes — blocker. Either the vision gets revised by an ADR, or the scope gets cut.
- Does the diff expand scope beyond the current "what this is for" paragraph? If yes, and no ADR paired — required follow-up.

### `meta/INVARIANTS.md`

- (Covered by per-invariant checks above.)
- Additionally: does the diff retire an invariant by implementation (the code path it protects is gone)? If yes — required follow-up: either restore the path, or retire the invariant explicitly via ADR and move it to the `Retired` section.

### `meta/ARCHITECTURE.md`

- Was a **new component** introduced (new module, new service boundary, new data store)? If yes, and `ARCHITECTURE.md` doesn't mention it — required follow-up.
- Was an **existing component removed or replaced**? If yes, and `ARCHITECTURE.md` still describes the old one as current — required follow-up.
- Did a **seam shift** (interface between components changed shape)? If yes, and the architecture's data-flow section is now wrong — required follow-up.
- Did a **dependency** enter or leave the top-level manifest (`pyproject.toml`, `package.json`, `go.mod`)? If yes, and `ARCHITECTURE.md`'s tech-stack or dependency section doesn't reflect it — required follow-up.

### `meta/adr/`

- Does the diff embody a **decision with rejected alternatives** — i.e. the author picked X over Y and Z? If yes, and no ADR — required follow-up.
- Does the diff **contradict an accepted ADR** without superseding it? If yes — blocker.
- Does the diff **execute** on a recently-accepted ADR? If yes, cite the ADR in the report's "checked and fine" section so the trail is visible.

### `AGENTS.md`

- Does the diff revise a **strong-default methodology** (e.g. "LLM at authoring only," "agents prepare, humans sign," "conflicts surface, never auto-merge," "controlled vocabularies, humans promote")? If yes, and no ADR — required follow-up.
- Does the diff **silently contradict** the methodology section? Flag as blocker if the contradiction is load-bearing (e.g. an LLM moved into runtime selection), required follow-up otherwise.

## Change-type signals

Patterns that almost always trigger at least one flag:

- **New database table or migration** → `ARCHITECTURE.md` data model section.
- **New external HTTP call** → check if it's at report time (I-3 / runtime-determinism methodology).
- **New LLM call** → check if runtime vs. authoring time; check for `AGENTS.md` methodology alignment.
- **New route / endpoint** → `ARCHITECTURE.md` API surface.
- **New background job or worker** → `ARCHITECTURE.md` + probably an ADR (it's a structural addition).
- **New config key** → is it documented? Is it in `.env.example`?
- **Dependency bump with breaking changes** → ADR on upgrade decision + `ARCHITECTURE.md` if the library is architecturally central.
- **Change to test scaffolding, CI, or eval harness** → `AGENTS.md` build/test section, and an ADR if the approach changes.
- **Dead code deletion** → verify it's truly dead (grep for references), no flag otherwise.

## Project-specific signals (MigrateAnywhere)

These are the high-signal checks for this repo specifically. When the diff touches any of these paths or surfaces, always run the noted check:

- **`app/rules/evaluator.py` or `app/rules/predicates/*`** → I-1 (not legal advice), I-2 (citations). The deterministic rules engine is the regulatory defense; changes here must preserve determinism and the citation chain.
- **`app/generation/*` (report generation)** → I-2 (every claim cites inline with source URL + last-verified date).
- **Chatbot code path** → I-3 (grounded or silent; must refuse out-of-scope).
- **Any new corridor-specific code** (per-country modules, per-corridor Python branches) → I-4 violation. Corridors are data, not code. Flag unless the new code is a general predicate implementation that happens to be motivated by a corridor.
- **LLM call moving into the report-generation critical path or pathway selection** → methodology violation (runtime determinism). Flag as blocker; needs ADR to reverse.
- **Changes to `extraction_review_queue` flow** → methodology check: does the new path preserve "human performs the approve POST"? If any code auto-publishes, blocker.
- **Changes to `pathway_field_provenance.conflicts_with`** → methodology: conflicts surface, never auto-resolve by source priority.
- **Changes to dimension/predicate registry** → methodology: controlled vocabularies, humans promote. Ensure no code path mints `status='core'` at runtime.
- **New scraping targets or scraping logic** → check `VISION.md` non-goal on paid anti-bot services; check `AGENTS.md` pipeline methodology.
- **Ingestion / chunking / embedding changes** → ADR-worthy almost always; plus `ARCHITECTURE.md` section on retrieval.

## What "checked and fine" should cover

When listing what you verified and confirmed is fine, be specific. Good examples:

- "Touched `app/rules/evaluator.py:142` — confirmed predicate is still called via `PREDICATE_REGISTRY` lookup, determinism preserved (I-1 intact)."
- "New dependency `httpx-cache` added to `pyproject.toml` — used only in `app/ingestion/fetcher.py`, not at report time (I-3 intact); `ARCHITECTURE.md` tech-stack table should be updated but this is a suggested, not required, follow-up since it's a dev-only dependency shape."
- "Deleted `app/rules/checks/old_predicate.py` — verified via grep no remaining references."

Bad examples:

- "Looks fine." (no coverage signal)
- "Tests pass." (not your job)
- "Well-written." (not your lane)
