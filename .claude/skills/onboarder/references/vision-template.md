# Vision

<!--
This file is owned by the Visionary skill. It is not edited as part of feature work.
If a change appears to require editing this file, that is itself a decision — the Documenter
writes an accompanying ADR recording the shift. Silent edits are not permitted.
-->

## Core claim

<!--
One sentence. What this project is, stated sharply enough to adjudicate.
Example: "A terminal-based note-taking tool for developers who live in git and want their notes to travel with their code."
Not: "A powerful, flexible note-taking platform."
-->

{ONE_SENTENCE_CLAIM}

## Elaboration

<!--
One paragraph. The audience, the core use case, the shape of the thing. Still no marketing language.
-->

{ONE_PARAGRAPH_ELABORATION}

## Non-goals

<!--
This is where the vision does its work. Each non-goal names something the project is explicitly
not trying to be, and says why. "Not X, because Y" is the template.

Good examples:
- NOT a general-purpose note-taking app — we're specifically for notes that belong in version control.
- NOT a sync service — users who want sync can use git; we don't run infrastructure.
- NOT a collaborative editor — we optimize for the individual developer's flow.

Weak examples (cut these):
- NOT slow (everyone's non-goal)
- NOT hard to use (vacuous)
-->

- NOT {X}, because {Y}.
- NOT {X}, because {Y}.
- NOT {X}, because {Y}.

## See also

- `INVARIANTS.md` — the operational constraints that fall out of this vision.
- `/meta/adr/` — the decision log, where every vision shift is recorded as an ADR.
