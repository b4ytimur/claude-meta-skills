# Issue relationships

An issue rarely stands alone. It is a child of an epic, blocked by a prerequisite, a successor to an older approach, or a duplicate of something already filed. Wiring those links at the moment of filing costs seconds; reconstructing them six months later from commit messages and memory costs hours.

The rule is **default-on**: for every issue you file or touch during a groom, check for each relationship type below. If one applies, wire it. The only valid reason to skip the `## Relationships` section is that you *checked* and there really is nothing — not that you didn't bother.

Two surfaces: **body text** (the `## Relationships` section, human-readable, greppable) and **formal GitHub links** (native sub-issue API, `Closes #N` in PRs, duplicate-close reason). Use both when both apply — body text alone does not create the UI links.

## The catalog

| Type | Direction | Body syntax | Formal wiring | When to use |
|---|---|---|---|---|
| **Parent** | this issue is a child of | `Parent: #N` | `gh api -X POST /repos/{o}/{r}/issues/N/sub_issues` | This is one of several sub-issues under an epic or larger effort. |
| **Sub-issue** | this issue has a child | `Sub-issue: #M` | (as above, filed on the parent) | This issue is the parent; the child tracks one slice. |
| **Blocked by** | cannot start until … | `Blocked by: #N` | Add `Blocks: #self` to issue N | A prerequisite must land first. |
| **Blocks** | this must land before … | `Blocks: #M` | Add `Blocked by: #self` to issue M | This issue is the prerequisite for something else. |
| **Supersedes** | replaces an older approach | `Supersedes: #N` | Close N with comment `Superseded by #self` | A new plan replaces an older one; close the older one. |
| **Superseded by** | has been replaced | `Superseded by: #M` | — (usually marked at close time) | Historical marker on the replaced issue. |
| **Duplicate of** | same as existing | `Duplicate of: #N` | `gh issue close self --reason "not planned" --comment "Duplicate of #N"` | You found an earlier issue covering the same thing. |
| **Related** | shares context, not dependency | `Related: #N, #M` | — | Same area, useful cross-link, but neither blocks the other. |
| **Closes (PR only)** | PR resolves this issue | `Closes #N` in PR body | GitHub auto-closes on merge | Only in PR bodies, not issues. |

## Body syntax

The `## Relationships` section is a flat bulleted list using the syntax above. One relationship per line. Bare `#N` references so GitHub auto-links them.

```markdown
## Relationships
- Parent: #10
- Blocked by: #42
- Blocks: #55
- Supersedes: #8
- Related: #17, #23
```

Skip any line that doesn't apply. If nothing applies, omit the section entirely — but only after checking.

For **duplicates** and **superseded** issues that will be closed immediately, you typically don't edit the body at all — the close comment + reason does the work. Body edits are for relationships that remain live.

## Formal wiring — commands

### Parent ↔ sub-issue

GitHub has a native sub-issues API. Body text like `Parent: #10` is greppable but does **not** create the UI panel link — only the API does.

```bash
# Wire issue N as a sub-issue of parent P in owner/repo:
gh api -X POST "/repos/{owner}/{repo}/issues/{P}/sub_issues" \
  -f sub_issue_id=$(gh api "/repos/{owner}/{repo}/issues/{N}" --jq .id)
```

Note: the `sub_issue_id` is the issue's internal numeric `id` (from the REST API), not its user-visible `#number`. The `--jq .id` dereference above fetches it.

Do both: wire the API link *and* write `Parent: #P` in the child's body. The body line is what humans read when they land on the issue from a search result; the API link is what the GitHub UI renders.

### Duplicates

Close the duplicate, don't edit the body:

```bash
gh issue close {new_number} \
  --reason "not planned" \
  --comment "Duplicate of #{existing_number}."
```

Then optionally add a comment on the original pointing to the closed duplicate, so anyone clicking through in either direction finds the trail.

### Supersedes

When a new approach replaces an older issue:

```bash
# On the new issue: keep it open, body has `Supersedes: #old`.
# On the old issue: close it.
gh issue close {old_number} \
  --reason "not planned" \
  --comment "Superseded by #{new_number}. Rationale: <one line>."
```

### Blocks / blocked-by — bidirectional

GitHub has no native "blocks" relationship. The link lives only in body text, so **wire both sides**:

- On the blocked issue: `Blocked by: #N` in the Relationships section.
- On the blocking issue: `Blocks: #M` in the Relationships section.

One-sided links rot — someone lands on the blocker not knowing anything depends on it, closes it early, and breaks the chain. Use `gh issue edit N --body-file -` (reading from stdin) or the GitHub web UI to add the back-reference.

### Closes (PR → issue)

In the PR body, not the issue body: `Closes #N` (or `Fixes #N` / `Resolves #N`). GitHub auto-closes the issue when the PR merges into the default branch. Do not also manually close — let the merge do it, so the close event is tied to the commit.

## Groom-time retrofits

When grooming the backlog, relationship-wiring is half the value of the pass. For each issue you touch:

- Is there an obvious parent epic now open that this should nest under? Wire it.
- Is something blocking this that's still open? Note it on both sides.
- Is a newer issue covering the same ground? Close as duplicate.
- Has the approach here been superseded by a later decision? Close as superseded.

Retrofitting relationships onto old issues is cheap and pays forward for anyone searching the backlog later.

## What not to do

- **Don't invent relationships to look tidy.** `Related: #17` on an issue that has nothing to do with #17 is noise. Every link should survive the question "why?"
- **Don't only use body text for parent/child.** The native sub-issues API is the formal surface; body text is a complement, not a substitute.
- **Don't let `Blocks` / `Blocked by` go one-sided.** Wire both ends or wire neither.
- **Don't use `Closes #N` in issue bodies.** It's a PR-only keyword; in issue bodies it does nothing and misleads readers.
- **Don't file a new issue when the right move is a comment on the existing one.** If the scope is "same issue, more context," add a comment — don't duplicate.
