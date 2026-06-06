# Architecture

<!--
This file is owned by the Documenter skill. It describes the system *as it is, right now*.
Written in present tense. Rewritten in place when it becomes wrong — never appended with "UPDATE:" notes.

Sections are inspired by arc42 but simplified. Add sections as the project warrants; remove
sections that don't apply. Over-structuring a small project is premature commitment.

The history of how the architecture got to its current shape lives in /meta/adr/, not here.
Cross-reference ADRs at the end of sections where relevant.
-->

## Vision reference

See `VISION.md` for the one-sentence claim and non-goals. This document assumes that vision and describes how the system realizes it.

## Context and scope

<!--
What is this system, viewed from the outside? What are its users, its neighboring systems,
its external interfaces? A diagram here is often useful (C4 Level 1) but prose alone is fine
for small projects.
-->

{CONTEXT_AND_SCOPE}

## Solution strategy

<!--
The shortest-possible summary of the fundamental architectural decisions. 2–5 sentences.
Every sentence here should be backed by at least one ADR. If it isn't, either the ADR is
missing or the statement doesn't belong.
-->

{SOLUTION_STRATEGY}

## Building blocks

<!--
The top-level structure of the codebase. What lives where, and what each part is responsible for.
One short paragraph per major module or package. A tree diagram is fine too.

Keep this current. When a module is renamed or removed, rewrite this section — don't leave
stale references.
-->

{BUILDING_BLOCKS}

## Runtime view

<!--
How the building blocks interact at runtime for the one or two most important flows.
Skip this section for projects where runtime is trivial (CLIs, libraries).
-->

{RUNTIME_VIEW_OR_OMIT}

## Crosscutting concepts

<!--
Things that apply everywhere and aren't owned by any single building block: logging,
error handling, configuration, security posture, how tests are organized. One subsection
per concept, each short.
-->

{CROSSCUTTING_CONCEPTS}

## Known risks and constraints

<!--
Things the team knows about that aren't fixed yet: tech debt, acknowledged limitations,
external dependencies with known risk. Be honest; this section ages well precisely because
it's honest.
-->

{RISKS_AND_CONSTRAINTS}

## See also

- `VISION.md` — why this project exists and what it is not.
- `INVARIANTS.md` — the operational constraints that must hold.
- `/meta/adr/` — the decision log explaining how we got here.
