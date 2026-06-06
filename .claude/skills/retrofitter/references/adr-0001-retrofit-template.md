# 0001: Adopt decision recording from this point forward

**Status:** Accepted
**Date:** {YYYY-MM-DD}

## Context

This project existed before adopting the three-skill documentation system (Onboarder, Documenter, Visionary) and the ADR discipline. Until this point, architectural decisions were made, but not systematically recorded. Some are readable from commits and code; most rely on the memory of the people who made them.

We want a durable decision record going forward, for the usual reasons: reducing re-litigation of settled questions, making reasoning visible to future contributors, and giving the Documenter and Visionary skills something to work against.

## Decision

Starting from {YYYY-MM-DD}, we record architecturally significant decisions as ADRs in `/meta/adr/`, following the Nygard format described in `/meta/CONVENTIONS.md`.

Decisions predating this date are implicit in the existing codebase. The absence of an ADR for a prior decision does not mean the decision didn't happen — it means it predates the discipline.

Where a past decision is structurally important and likely to cause future confusion, we may write a *retrofit ADR* for it. Retrofit ADRs carry Status `Accepted (retrofit — inferred {YYYY-MM-DD})` and include a Context section that opens with a standard retrofit disclosure: "This ADR was written retrospectively during the retrofit of {DATE}. The reasoning below is reconstructed from {code, commits, prior discussion}." Retrofit ADRs are optional and should be written sparingly — 2–5 for the whole project history is typical; more than that usually indicates effort spent better elsewhere.

From this ADR forward, all structurally significant new decisions are recorded as standard ADRs.

## Consequences

**Easier going forward**: decisions have a durable record. New contributors can read the log. Superseded decisions remain visible alongside the decisions that replaced them.

**Partial history**: the ADR log is not a complete history of the project. Anyone relying on it for decisions made before {YYYY-MM-DD} should expect gaps, and should read retrofit ADRs with the understanding that they are reconstructions, not contemporaneous records.

**Overhead**: every structurally significant decision now requires writing prose. The Documenter's judgment about ADR-worthiness (see `/meta/CONVENTIONS.md`) keeps this from becoming noise.

**Locked in**: the `/meta/adr/` location and the Nygard format. Changing either requires migrating existing ADRs.

## Alternatives Considered

**Retroactively writing ADRs for every past decision.** Rejected because (a) many decisions are no longer well-remembered, (b) the labor is disproportionate to the value — 90% of past decisions are either obvious from the code or no longer relevant, and (c) fabricated contemporaneous-looking ADRs would be worse than no ADR: they would misrepresent the historical record.

**Using the existing commit log as the decision record.** Rejected because commit messages describe what changed, not why, and git history is linear rather than decision-structured. The Documenter's distinction between ADR-worthy decisions and commit-log items exists precisely to filter signal from noise.

**Deferring decision recording until "things stabilize."** Rejected because projects never stabilize; deferring indefinitely is equivalent to not doing it. Starting imperfectly today produces a better record than starting perfectly never.
