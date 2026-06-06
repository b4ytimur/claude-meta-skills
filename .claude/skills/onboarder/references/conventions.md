# Conventions

This document defines the formats and rules that govern `/meta` in this repository. It is copied verbatim from the Onboarder's canonical version; do not modify per-project. If the canonical version evolves and you want to adopt updates, replace this file wholesale rather than hand-editing.

## Ownership

Every file in `/meta` has exactly one owner-skill. Other skills may read, but only the owner writes.

| File | Owner |
|---|---|
| `/meta/VISION.md` | Visionary |
| `/meta/INVARIANTS.md` | Visionary |
| `/meta/ARCHITECTURE.md` | Documenter |
| `/meta/adr/*.md` | Documenter |
| `/meta/CONVENTIONS.md` | Onboarder (stable after init) |
| `/AGENTS.md` | Onboarder (stable after init, audited by Visionary) |

Cross-boundary edits are not silent operations. When the Visionary changes `VISION.md` or `INVARIANTS.md`, the Documenter writes an accompanying ADR recording the shift.

## ADR format

ADRs follow the Nygard format (Michael Nygard, 2011).

**Filename**: `NNNN-kebab-case-slug.md`, where `NNNN` is zero-padded to four digits and monotonically increasing with no gaps.

**Structure**:
```
# NNNN: Short imperative statement of the decision

**Status:** Accepted | Proposed | Deprecated | Superseded by NNNN
**Date:** YYYY-MM-DD
**Supersedes:** NNNN (if applicable)

## Context

What forces are at play. What problem is being solved. What constraints or invariants are relevant (cite them by number from INVARIANTS.md if so).

## Decision

What was decided, in active voice ("We chose X" not "X was chosen").

## Consequences

What becomes easier, harder, or locked in. Include the negative consequences, not just the positive.

## Alternatives Considered

What else was on the table. For each alternative, one sentence on what it was and one sentence on why it lost. This section is not optional.
```

## Status vocabulary

- **Proposed**: under discussion, not yet agreed.
- **Accepted**: the current decision, in force.
- **Deprecated**: the decision is no longer recommended but has not been replaced.
- **Superseded by NNNN**: replaced by a newer ADR. Link in the status line.

Transitions are one-way: Proposed → Accepted → (Deprecated | Superseded). Accepted ADRs are immutable except for the single operation of updating Status to `Superseded by NNNN` when a new ADR replaces them.

## What warrants an ADR

Write an ADR when the decision is:
- Structurally significant (affects module boundaries, deployment shape, core abstractions).
- Hard to reverse (schema changes, public API shape, dependency choices).
- Touches an invariant.
- Introduces or removes a significant dependency.
- Would be debated if revisited.

Do not write an ADR for:
- Typo fixes, renames without semantic weight.
- Refactors that preserve structure and interfaces.
- Individual function or method additions.
- Formatting, linting, style changes.

The test: if removing this entry wouldn't make a future maintainer's life harder, don't write it.

## Supersession ritual

When a new ADR replaces a prior one:

1. The new ADR names the prior in its header: `**Supersedes:** [NNNN](NNNN-prior-slug.md)`.
2. The prior ADR's Status line is edited from `Accepted` to `Superseded by NNNN` with a link to the new ADR. This is the only permitted edit to an accepted ADR.
3. `/meta/adr/README.md` is updated to reflect both status changes.

The prior ADR's body is *never* edited. Its value is precisely that it preserves the thinking of the time.

## ARCHITECTURE.md conventions

Written in present tense. Rewrite affected sections when they become wrong; do not append "UPDATE:" annotations. The file should always read as if written fresh today.

Cross-reference ADRs at the end of sections where relevant: `See ADR-NNNN for the reasoning.` This is the bridge between the current-state map and the decision history.

Sections are inspired by arc42 but simplified. Typical top-level sections:
- Vision (one-sentence reference, linking to VISION.md)
- Context and scope
- Solution strategy
- Building blocks
- Runtime view (if relevant)
- Crosscutting concepts
- Known risks and constraints

Add or remove sections as the project warrants. Over-structuring a small project is premature commitment.

## INVARIANTS.md conventions

A numbered list of 2–7 imperative statements, each one sentence, each testable in principle. Prefer negative form ("must not", "shall not") when sharper. Each invariant should have teeth — the opposite should be a position someone might plausibly hold.

Invariants are referenced by number elsewhere: "This change violates I-3." Keep numbering stable; if an invariant is removed, mark it `[retired]` rather than renumbering, so references in old ADRs remain resolvable.

## VISION.md conventions

Under a page. One sentence of core claim, a paragraph of elaboration, a list of explicit non-goals with reasons. No marketing language. No goal lists. The file should adjudicate — it should sometimes say no to proposals.

## AGENTS.md conventions

Short. Points at `/meta/VISION.md` and `/meta/INVARIANTS.md` as required pre-reading. Names the ownership rules. Links to `/meta/CONVENTIONS.md`. Tool-specific files (`CLAUDE.md`, `.cursor/rules/`) exist only if a tool has features AGENTS.md can't express, and they reference AGENTS.md rather than duplicate it.
