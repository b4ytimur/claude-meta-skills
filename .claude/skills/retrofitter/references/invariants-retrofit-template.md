> **DRAFT — RETROFIT FROM {YYYY-MM-DD}**
>
> This file was drafted by the Retrofitter skill based on inference from the existing codebase. It has NOT yet been confirmed by a human.
>
> **Invariants are the hardest thing to retrofit.** They live in what the project consistently does and — often more revealingly — what it consistently refuses to do. The Retrofitter has proposed invariants based on patterns it could see, but real invariants may be stronger, narrower, or entirely different from what's drafted below.
>
> **Before committing this file as canonical**:
> 1. Review each proposed invariant.
> 2. For each: is it real, is it currently respected, would violating it genuinely change the nature of the project?
> 3. Delete any invariants that are merely "things we usually do" rather than "things that must remain true."
> 4. Add any invariants the Retrofitter missed.
> 5. Rewrite any that are too soft ("we prefer X") into imperative form ("X must" or "X must not").
> 6. Remove this entire DRAFT block from the top of the file.
>
> Until the DRAFT block is removed, this file is not owned by the Visionary and should not be cited by other skills as authoritative.

---

# Invariants

Invariants are the constraints that, if broken, make this a different project. Each is numbered for stable reference; retired invariants keep their number and move to the `Retired` section.

## Active (DRAFT — retrofit)

<!--
Each drafted invariant below includes the signal that suggested it.
Confidence ranges vary — read the notes carefully.
-->

- **I-1 (DRAFT)**: {IMPERATIVE_INVARIANT_STATEMENT}
  - *Inferred from*: {signal in codebase}
  - *Confidence*: {high | medium | low}
  - *Please confirm*: does this hold? Should it?

- **I-2 (DRAFT)**: {IMPERATIVE_INVARIANT_STATEMENT}
  - *Inferred from*: {signal in codebase}
  - *Confidence*: {high | medium | low}
  - *Please confirm*: does this hold? Should it?

- **I-3 (DRAFT)**: {IMPERATIVE_INVARIANT_STATEMENT}
  - *Inferred from*: {signal in codebase}
  - *Confidence*: {high | medium | low}
  - *Please confirm*: does this hold? Should it?

<!--
When reviewing:
- If an invariant is real and well-stated, remove the (DRAFT) marker, the inferred-from line,
  and the confidence/confirmation notes. Leave just the numbered statement.
- If it's not actually an invariant, delete the entry entirely and renumber the rest.
- If it's right but weakly stated, sharpen the wording.
-->

## Retired

_None yet._

## Questions the Retrofitter couldn't answer

<!--
List any potential invariants the Retrofitter noticed but couldn't confidently draft.
The user should answer these explicitly.
-->

- {Open question about potential invariant}
- {Open question about potential invariant}
