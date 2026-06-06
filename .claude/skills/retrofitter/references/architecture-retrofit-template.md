# Architecture

<!--
This file is owned by the Documenter skill. It describes the system *as it is, right now*.
Written in present tense.

This retrofit version was drafted by the Retrofitter by reading the existing codebase.
Architecture content is typically high-confidence — the code directly supports it.
No DRAFT marker on this file; observational content doesn't need the same review ritual
as inferred vision/invariants. Still, please review and correct before committing.
-->

## Vision reference

See `VISION.md` for the one-sentence claim and non-goals. This document describes how the system currently realizes that vision.

## Context and scope

<!--
What is this system, viewed from the outside? Users, neighboring systems, external interfaces.
Read from: README, entry points, any existing architecture docs, the deploy / runtime config.
-->

{CONTEXT_AND_SCOPE}

## Solution strategy

<!--
The shortest-possible summary of the fundamental architectural decisions, AS THEY CURRENTLY STAND.
Read from: module structure, dependency choices, framework patterns in use.
Note: this is describing the current state, not justifying it. The justification (where knowable)
lives in retrofit ADRs if the user chose to backfill any.
-->

{SOLUTION_STRATEGY}

## Building blocks

<!--
The top-level structure of the codebase. Read directly from the directory tree.
One short paragraph per major module or package.
-->

{BUILDING_BLOCKS}

## Runtime view

<!--
How the building blocks interact at runtime for the one or two most important flows.
Often readable from main.*/cmd/*/entry points and following the call graph.
Skip this section if runtime is trivial.
-->

{RUNTIME_VIEW_OR_OMIT}

## Crosscutting concepts

<!--
Logging, error handling, configuration, security posture, test organization.
Read from: config modules, shared middleware, error types, test layout.
-->

{CROSSCUTTING_CONCEPTS}

## Known risks and constraints

<!--
This section is often especially valuable in retrofits — there's usually tech debt the
project lives with that should be acknowledged rather than hidden. The Retrofitter may
have inferred some; the user should add the rest honestly.
-->

{RISKS_AND_CONSTRAINTS}

## See also

- `VISION.md` — why this project exists and what it is not.
- `INVARIANTS.md` — the operational constraints that must hold.
- `adr/` — the decision log, starting from the retrofit point forward.
