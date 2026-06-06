# NNNN: {Short imperative statement of the decision}

<!--
Filename convention: NNNN-kebab-case-slug.md, where NNNN is zero-padded to four digits
and monotonically increasing with no gaps. Find the highest existing number in /meta/adr/
and add 1.

The title is a short imperative statement, not a noun phrase.
Good: "0007: Use PostgreSQL for primary datastore"
Bad:  "0007: Database choice"
-->

**Status:** Accepted
**Date:** {YYYY-MM-DD}

<!-- Add the line below only if this ADR replaces a prior one. -->
<!-- **Supersedes:** [NNNN](NNNN-prior-slug.md) -->

## Context

<!--
What forces are at play. What problem is being solved. What constraints shape the choice.
If one or more invariants from /meta/INVARIANTS.md are in play, cite them by number
(e.g., "This decision is constrained by I-3: the CLI must function without network access").

If this change appeared to violate an invariant and was escalated to the Visionary, record
the outcome here: either the invariant was tightened, the change was rejected, or the
invariant itself was revised (which is its own ADR).

Keep this section tight. 2–5 short paragraphs is typical.
-->

{CONTEXT}

## Decision

<!--
What was decided, in active voice. "We chose X" not "X was chosen." Name the thing chosen
and, briefly, the shape of the choice.
-->

{DECISION}

## Consequences

<!--
What becomes easier, harder, or locked in. Include the negative consequences — an ADR that
lists only upsides is hiding something.

A useful structure:
- **Easier**: what this decision unlocks or simplifies.
- **Harder**: what this decision makes more expensive or slower.
- **Locked in**: what future decisions this constrains.
-->

{CONSEQUENCES}

## Alternatives Considered

<!--
What else was on the table. For each alternative, one sentence on what it was and one
sentence on why it lost. This section is NOT optional — it's what distinguishes an ADR
from a commit message.

Weak: "We considered other options but they weren't as good."
Strong: "PostgreSQL: mature, well-understood, but adds ops burden. Rejected because we
        want zero-ops for the MVP phase. SQLite: zero-ops, but single-writer limits
        concurrent load. Rejected because we expect multi-writer traffic from day one.
        DynamoDB: zero-ops and scales, but ties us to AWS. Rejected per I-2 (no single
        cloud lock-in)."
-->

- **{Alternative A}**: {what it was}. {why it lost}.
- **{Alternative B}**: {what it was}. {why it lost}.
- **{Alternative C}**: {what it was}. {why it lost}.
