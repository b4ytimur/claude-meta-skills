# Invariants

<!--
This file is owned by the Visionary skill. It lists 2–7 constraints that must remain true
for this to still be *this* project. If any of these break, the project has become a different project.

Each invariant is:
- One sentence.
- Imperative ("must not" / "shall not" preferred when sharper).
- Testable in principle — a reasonable human or linter could decide whether a change violates it.
- Contested — the opposite should be a position someone could plausibly hold.

Bad invariants (cut these):
- I-X: The code must be clean. (Not testable.)
- I-X: We value performance. (Not an invariant, a sentiment.)
- I-X: Tests must pass. (True of every project; no teeth.)

Good invariants:
- I-X: No public API may be removed without a deprecation cycle of at least one release.
- I-X: The CLI must function without network access.
- I-X: No feature may require a background daemon.
-->

Invariants are numbered for stable reference. If an invariant is retired, mark it `[retired]` rather than renumbering — old ADRs reference these numbers, and those references must remain resolvable.

## Active

- **I-1**: {TERSE_IMPERATIVE_INVARIANT}
- **I-2**: {TERSE_IMPERATIVE_INVARIANT}
- **I-3**: {TERSE_IMPERATIVE_INVARIANT}

## Retired

<!-- Moved here when an invariant is deliberately removed. Keep the number; add a note about which ADR retired it. -->

_None yet._
