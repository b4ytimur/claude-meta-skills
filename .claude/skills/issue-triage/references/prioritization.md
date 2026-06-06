# Prioritization

The goal is to answer: *what should I work on next?* Everything else is infrastructure for answering that.

## The default: Now / Next / Later / Wontfix

Four buckets. Words, not numbers.

- **Now** — working on it this week, or picking up the moment the current Now clears. Keep this to ≤5.
- **Next** — queued behind the Nows. Roughly ordered, but the order matters less than the boundary between Next and Later.
- **Later** — real, but no timeline. This is where most things live. Revisit quarterly; items that never promote to Next probably want to be closed.
- **Wontfix** — decided against. Applied on close so the search history captures the decision.

This is enough signal for a solo or small-team project. No story points, no T-shirt sizes.

## The test: does your bucket need more resolution?

Use numeric or matrix scoring (RICE, value-effort, etc.) only when:

- Your backlog is large enough that bucketing loses too much information (>50 items in Next, say).
- You genuinely need to defend prioritization to someone else.
- You're planning across multiple people's time and trading off effort matters.

None of those usually apply to a solo project. Start with Now/Next/Later, promote to scoring only if the simpler system breaks down.

## Anti-patterns

**"Everything is Now."** If your Now bucket has 15 items, it's a backlog, not a focus list. Cut to 3–5 or admit that some are actually Next.

**"Nothing is Now."** If you can't name what you're working on this week, the problem isn't prioritization — it's direction. Step back to the vision / roadmap, not the ticket tracker.

**"I'll prioritize by deadline."** Deadlines are constraints on *when*, not decisions about *what*. Most backlog items don't have real deadlines; the ones that do should be tagged separately, not used as the primary sort.

**"I'll prioritize by effort."** Doing the easy things first feels good but produces a backlog of all the important-hard things. Prioritize by *impact weighted by likelihood of actually finishing this week*, not by effort alone.

**Scoring with made-up numbers.** If the RICE score is "4 × 3 × 0.8 ÷ 2 = 4.8," you've produced a false-precision artifact. Either use scoring because you genuinely have the data, or don't use it.

## Prioritization in a grooming pass

When grooming:

1. **Close first.** Start with candidates to close. Closing is the highest-leverage move.
2. **Clarify second.** Rewrite vague issues before bucketing them; you can't prioritize what you can't understand.
3. **Bucket third.** Put each remaining issue in Now / Next / Later.
4. **Cap Now.** If Now has too many items, demote the weakest to Next. Protect focus by defending the cap.
5. **Summarize.** Tell the user what moved. "Closed 6, clarified 4, Now: 3 items, Next: 8, Later: 22." Don't re-list every issue.

## Project-specific prioritization

When `AGENTS.md` or `INVARIANTS.md` is present, prioritization should respect:

- **Invariant violations are `kind:bug` at priority:now by default.** Not "next-sprint important" — "fix this before anything else" important. If the user wants to downgrade, require them to say why.
- **Non-goal items are `priority:wontfix` by default.** From `VISION.md` non-goals: if someone files "add Airflow orchestration," the triage response is not "put it in Later" — it's "this is a stated non-goal; wontfix unless an ADR reverses the non-goal."
- **Deferred methodology changes stay Later.** Items that would move methodology (e.g. "move selection into an LLM call") go to Later with a note that promotion requires an ADR first.
