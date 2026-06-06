# Issue body template

An issue body exists so that a stranger (or future-you) can pick up the ticket and act on it without needing the original conversation. That's the test. If rereading the body six months from now leaves you confused, it failed.

## The minimum viable structure

Four parts. In order.

```markdown
## Problem / capability
<1–3 sentences. What is broken, or what capability is being added. Stated in terms of
user-visible behavior or project goal, not file names. "Pipeline silently drops records
when the fetcher retries" not "fetcher.py needs refactoring.">

## Acceptance criteria
- [ ] Checkable outcome 1
- [ ] Checkable outcome 2
- [ ] Checkable outcome 3

## Relationships
- Parent: #N            (if this is a sub-issue of an epic — also wire via sub-issues API)
- Blocked by: #N        (if a prerequisite must land first — also add `Blocks: #self` to N)
- Blocks: #M            (if this must land before something else)
- Supersedes: #N        (if this replaces an older approach — close N as superseded)
- Related: #N, #M       (same context, not a dependency)

## Links
- Invariant: I-N (if applicable)
- ADR: adr/NNNN-slug.md (if applicable)
- File hint: path/to/file.py (optional)
```

Four sections. Keep `Problem` and `Acceptance criteria` always. Keep `Relationships` unless you actually checked and nothing applies — its absence should be a conscious decision, not an omission. `Links` is for invariants, ADRs, and file hints (cross-references to *non-issue* artifacts); it is separate from `Relationships`, which is for issue-to-issue wiring. See `relationships.md` for the full catalog and the commands that wire parent/child and duplicates at the API level.

## Rules

- **Title is imperative.** "Fix X" / "Add Y" / "Investigate Z." Under 70 chars. Specific enough to skim a list of 30 and know what each one is.
- **Problem first, mechanism second.** Lead with what the user sees or what capability matters, not what code changes. Mechanism goes in the file-hint line at the bottom if useful.
- **Acceptance criteria are checkable.** "It works" is not a criterion. "Running `make test` passes; new integration test `test_fetcher_retry_preserves_records` green" is.
- **Three criteria is a good target.** If you have 10 acceptance criteria, the issue is an epic — split it. If you have 0, you don't know when it's done; think harder before filing.
- **Links matter.** Invariant citations and ADR links are the project-specific glue. "This touches I-2" in the body makes the invariant-audit grep (`gh issue list --search "I-2"`) work.

## Variants

### Bug variant

Add reproduction + expected/actual *above* acceptance criteria:

```markdown
## Problem
<user-visible symptom>

## Reproduction
1. <step>
2. <step>

## Expected
<what should happen>

## Actual
<what does happen>

## Acceptance criteria
- [ ] <fix verified with a test that fails on current main and passes on the fix>

## Links
...
```

### Spike variant

Spikes produce *information*, not *code*. The default deliverable is an issue comment — short write-up plus decision — not an ADR. Write an ADR only when the decision is load-bearing enough to outlive the issue tracker (architecturally central, hard to reverse, legal/compliance weight).

```markdown
## Question
<what are we trying to learn>

## Timebox
<e.g. "one afternoon" or "2 hours">

## Deliverable
- [ ] Findings + decision (go / no-go / needs-more-info) recorded as a comment on this issue
- [ ] If architecturally load-bearing: paired ADR lands as `Status: Accepted` at spike-close (not `Proposed`)

## Links
...
```

**After a spike concludes**

- **Decision is the deliverable. Implementation is not a follow-up issue.** When the answer is "go," close the spike and implement in a regular PR. The PR description cites the spike issue (and the ADR, if one exists). Do not open a second ticket titled "execute what we just decided" — that's ceremony with no informational content.
- **Conditions belong in the same artifact.** If the decision is "go, with conditions A/B/C," those conditions go into the spike's comment (or the Accepted ADR) — not into a follow-up ADR that promotes the first one. Two ADRs for one decision is the tell that deliberation bled into ceremony.
- **ADR status at spike-close is `Accepted`, not `Proposed`.** `Proposed` is for genuine multi-stakeholder deliberation over weeks. If a spike's whole job was to reach a decision and a decision was reached, the status is `Accepted`. "Waiting for the user to promote it" is not a real proposed state — the user's review happened inside the spike.

### Feature / capability variant

Same as the default, but prepend a one-line user-facing framing:

```markdown
## User-facing framing
As a <user type>, I want <capability>, so that <outcome>.

## Capability
<what we're building, 1–3 sentences>

## Acceptance criteria
...

## Links
...
```

Use this format sparingly — "user story" framing adds value when the issue affects the product surface, not when it's internal plumbing.

## What to exclude

- **Rambling context.** If the conversation took three paragraphs to explain, the issue body doesn't need all three. Distill.
- **Implementation plan.** That belongs in the PR, not the issue. Exception: a spike whose job is to produce the plan.
- **Who-said-what narrative.** "Alice mentioned in Slack that …" — link the Slack message or paraphrase the decision; don't retell the meeting.
- **Status / in-progress notes.** Those belong on the project board column, as comments on the issue, or in a PR description — not in the body.
