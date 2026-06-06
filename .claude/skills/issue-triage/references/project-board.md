# Project board setup

GitHub Projects can do a lot. Most of it you don't need. The goal is a board that reflects *what's happening*, not a project-management system that requires tending.

## Default shape

**One project. Four views. No iterations.**

### Structure

- **Project**: one board for the whole repo (or whole org if you have tightly-coupled repos). Don't create per-corridor, per-area, or per-milestone boards.
- **Fields**:
  - `Status` (single-select): `Inbox`, `Now`, `Waiting`, `Done`. That's it — four values.
  - `Priority` (single-select, optional): mirrors the priority label. Only add if you find yourself filtering by it on the board frequently; otherwise the label is enough.
  - `Area` (single-select, optional): mirrors area labels.
- **Views**:
  - **Board** — grouped by Status. Your primary working view.
  - **Now** — table filtered to `status:Now`, sorted by recent activity. Your "what am I doing" view.
  - **Waiting** — table filtered to `status:Waiting`. Forces you to revisit blocked items.
  - **Recent** — table sorted by updated date descending. Quick "what moved this week."

### What `Status` means

- **Inbox**: added to the project but not yet triaged into a bucket. Goal: keep this small. Every grooming pass empties it.
- **Now**: actively being worked OR next up within a week. Target ≤5.
- **Waiting**: blocked on something external (review, dependency, user decision, data from a third party). Must have a waiting-for note in the issue body. If it's been waiting >30 days, re-evaluate.
- **Done**: closed. Or use the auto-close-on-issue-close automation; remove from the board periodically.

## What NOT to set up

**Iteration fields / sprints** — designed for teams with fixed cadences. Solo / small-team projects flow continuously; forcing a sprint boundary adds ceremony without signal.

**Story points** — correlation with actual complexity is weak even in large teams; on small teams it's astrology. If you need to flag "this one is unusually big," use `kind:spike` to timebox an investigation first.

**Burndown / velocity tracking** — these charts exist to explain to stakeholders why things are late. If you don't have stakeholders demanding this, you don't need the charts.

**Kanban columns beyond four** — `To Do / In Progress / In Review / QA / Staging / Done` is a process-heavy shape that belongs in a company with handoffs between roles. Solo: `Inbox / Now / Waiting / Done` is enough.

**Multiple projects** — "a project per release," "a project per feature area" usually means none of them get maintained. One project, use labels and views to slice.

**Automation beyond the basics** — auto-add on issue creation is fine. Auto-add-to-Now-on-label, auto-move-on-assign, etc. tends to produce board drift you have to clean up.

## Milestones

Milestones are for real release boundaries or externally-visible commitments:
- "TR→NL corridor ships" — yes.
- "Q2 work" — no, use priority labels.
- "Version 1.0" — yes, if you're planning a release announcement.
- "Internal refactor phase" — no, nothing visible happens at the boundary.

Rule: if nothing user-visible happens when the milestone closes, don't create it.

## Adopting on a project that already has boards

When a project already has GitHub Projects set up:

1. Inspect: `gh project list --owner <user>`, then `gh project view <id> --format json` for each.
2. For each existing project, ask: is it maintained (has been touched in last 30 days)? If not, close it.
3. If multiple boards exist and most are stale, propose consolidating to one.
4. Don't reorganize wholesale on the first pass — propose 3–5 concrete changes and confirm before applying.

## Implementing via `gh`

```bash
# Create a project (GraphQL; gh project create is available)
gh project create --owner "<user>" --title "<repo-name>"

# Add a Status field if the default doesn't fit
gh project field-create <project-number> --owner <user> --name Status --data-type SINGLE_SELECT \
  --single-select-options "Inbox,Now,Waiting,Done"

# Add issues to the project
gh project item-add <project-number> --owner <user> --url <issue-url>
```

Show each command to the user before running it.
