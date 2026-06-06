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

## Project-specific signals (fill in per repo)

This section is intentionally a stub. The most useful part of any review checklist
is the list of high-signal paths and surfaces *for this specific codebase* —
the modules or flows where a change should always trigger a particular check.

Replace this block with a bulleted list shaped like:

- **`<path or surface>`** → which invariant(s) it touches, and what to verify.
- **`<load-bearing module>`** → which methodology gate applies (ADR-worthy? requires `ARCHITECTURE.md` update? must preserve a specific property like determinism, idempotency, human-in-the-loop?).
- **`<integration boundary>`** → which `VISION.md` non-goal or `INVARIANTS.md` constraint could be violated by a careless change.

Keep the list to the highest-signal items — the ones where forgetting the check
has actually caused trouble. A long list rots; a short, sharp one survives.

When deriving the list, look at past incidents, past missed reviews, and the
modules that `INVARIANTS.md` directly constrains.

## What "checked and fine" should cover

When listing what you verified and confirmed is fine, be specific. Good examples:

- "Touched `<module>:<line>` — confirmed the load-bearing call path is unchanged, invariant I-N intact."
- "New dependency added to `pyproject.toml` / `package.json` — used only in `<module>`, not at the boundary I-N constrains; `ARCHITECTURE.md` tech-stack table should be updated, but suggested rather than required since the usage is dev-only."
- "Deleted `<old module>` — verified via grep no remaining references."

Bad examples:

- "Looks fine." (no coverage signal)
- "Tests pass." (not your job)
- "Well-written." (not your lane)
