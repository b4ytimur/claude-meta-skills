# 0001: Record architecture decisions

**Status:** Accepted
**Date:** {YYYY-MM-DD}

## Context

We need to record the architectural decisions made on this project — not just what was decided, but why, what was considered and rejected, and what consequences followed. Without such a record:

- Future maintainers (including our future selves) re-litigate settled questions.
- The reasoning behind decisions is lost; only the outcomes remain visible in the code.
- Superseded decisions look identical to never-considered alternatives.

The project also uses a three-skill documentation system (Onboarder, Documenter, Visionary) with strict ownership boundaries. That system depends on a standard decision-log format that all three skills understand.

## Decision

We use Architecture Decision Records (ADRs) as described by Michael Nygard (2011).

Each ADR lives in `/meta/adr/` as a file named `NNNN-kebab-case-slug.md`, where `NNNN` is a four-digit zero-padded sequence number. Each ADR follows the Nygard structure: Title, Status, Date, Context, Decision, Consequences, Alternatives Considered.

Accepted ADRs are immutable except for the single permitted operation of updating Status to `Superseded by NNNN` when a newer ADR replaces them.

`/meta/adr/README.md` maintains a status table across all ADRs for quick navigation.

Full format details live in `/meta/CONVENTIONS.md`.

## Consequences

**Easier**: onboarding (new contributors can read the decision log); revisiting (when a question resurfaces, we can check whether it was decided and why); detecting drift (an ADR log that shows invariants being bent is a visible signal).

**Harder**: every significant decision requires writing prose. Small decisions are tempting to skip; we rely on the Documenter's judgment about what warrants an ADR versus a commit-log item.

**Locked in**: the `/meta/adr/` location and the Nygard format. Changing either requires migrating existing ADRs.

## Alternatives Considered

**A single growing `HISTORY.md` file.** Simpler to start. Rejected because it doesn't scale past roughly 50 entries, and the common "edit-in-place with date stamps" pattern destroys the thinking-of-the-time that makes decision logs valuable.

**No decision log; rely on git history and code comments.** Minimum overhead. Rejected because git messages describe what changed, not why, and because comments get stale relative to the code they annotate.

**A wiki or external docs site.** Decouples docs from code. Rejected because the docs must travel with the code for this system — the Visionary and Documenter skills assume `/meta/` lives in the repo and is version-controlled alongside implementation.
