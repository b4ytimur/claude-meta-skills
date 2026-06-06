---
name: TR→DE first onboarded corridor
description: Project state — first batch of 6 review items landed 2026-04-25; first triage 2026-04-27
type: project
---

TR→DE was the first onboarded corridor (commit ef60a01, "TR→DE first onboarded corridor"). First batch of 6 pending items extracted 2026-04-25, first triage run 2026-04-27.

**Why:** This is the corridor where calibration patterns will form. The operator's first-time choices (which near-miss names win, how strict on empty-content rejection, how to handle silent-True) define the convention for every later corridor. Treat each operator override here as a high-value calibration signal.

**How to apply:**
- When triaging future TR→DE items, expect references to: `eu_blue_card`, `opportunity_card`, `skilled_worker_18a_18b`, `family_reunification`, `qualification_recognition`. Cross-reference against the first batch when shapes overlap.
- Check this batch's outcomes (look for `feedback_*.md` after the operator runs the registry) to learn how the operator resolved the near-miss clusters and the silent-True problem.
- The cleanest sources in the first batch were `make-it-in-germany.com/...` URLs; BAMF EN pages were thin orientation prose. Bias future source-priority discussion accordingly.
