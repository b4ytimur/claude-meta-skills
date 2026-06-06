---
name: silent-True trap closed at approve gate; runtime evaluator still permissive
description: Reference — predicate enforcement state after PRs #79, #85, #86 and ADR-0013 (as of 2026-04-28)
type: reference
---

As of 2026-04-28, the silent-True failure mode is closed at the **approve gate** (PR #79, doc clarification PR #86): `backend/app/api/routes/review.py:299` refuses to publish a pathway whose DSL references a predicate name without an entry in the Python `PREDICATE_REGISTRY` dict. The runtime evaluator (`backend/app/rules/evaluator.py`) still returns True for unregistered predicate names with a "check skipped" note — that's intentional, lets a corridor reference a name before the callable lands, and is no longer a publish-time risk.

`backend/app/rules/predicates.py` at HEAD defines 3 callables:
- `recognised_in_anabin` (PR #85)
- `eu_blue_card_salary_floor` (canonical name; supersedes near-misses like `eu_blue_card_salary_threshold_*`)
- `opportunity_card_points_gte_6`

ADR-0013 made fail-closed semantics canonical: missing input returns False unless the predicate explicitly opts in to fail-open.

**How to apply:**
- An item is no longer unsafe to APPROVE-READY merely because its DSL contains predicate nodes — the approve gate will catch a missing callable. Still grep `PREDICATE_REGISTRY` keys to confirm registration so REGISTER-FIRST proposals are correct.
- The DB row in `predicate_registry` is a separate gate from the Python callable — both are required for approve. An item can have the callable but lack the DB row (e.g., `eu_blue_card_salary_floor` callable exists but no DB row at HEAD per the user's prompt 2026-04-28); flag those as REGISTER-FIRST with "DB row only, callable already present."
- Skeleton conventions in this file: missing input returns False (fail-closed) per ADR-0013. The earlier docstring/REVIEWING.md drift from 2026-04-27 is now resolved — the file's docstring is authoritative.
- When proposing a near-miss predicate name in a triage report, prefer the canonical name already in the file (e.g., `eu_blue_card_salary_floor`) over the extractor's verbose proposal.
