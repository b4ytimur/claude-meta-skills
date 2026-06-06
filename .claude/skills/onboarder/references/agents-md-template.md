# AGENTS.md

<!--
This file is the universal entry point for AI coding agents (Claude Code, Cursor, Copilot, Codex,
and anything else that reads the AGENTS.md standard). Keep it short. Point at the canonical docs
rather than duplicating them.

Tool-specific files (CLAUDE.md, .cursor/rules/) should exist only if a tool needs features
AGENTS.md can't express, and they should reference this file rather than duplicate its content.
-->

## Project: {PROJECT_NAME}

{ONE_LINE_PROJECT_DESCRIPTION}

## Required reading before any work

Before generating code, writing documentation, or making decisions in this repository, read:

1. **`/meta/VISION.md`** — what this project is for, and what it is explicitly not.
2. **`/meta/INVARIANTS.md`** — the numbered constraints that must remain true. Cite invariants by number (I-1, I-2, ...) when they apply to a change.

Do not skip this step. The vision and invariants are what prevent local decisions from collectively drifting the project into something it isn't meant to be.

## Documentation system

This repository uses a three-skill documentation system with strict ownership boundaries:

| File | Owner | Purpose |
|---|---|---|
| `/meta/VISION.md` | Visionary | Core claim and non-goals |
| `/meta/INVARIANTS.md` | Visionary | Numbered operational constraints |
| `/meta/ARCHITECTURE.md` | Documenter | Current-state map, present tense |
| `/meta/adr/*.md` | Documenter | Immutable decision log (Nygard ADR format) |
| `/meta/CONVENTIONS.md` | Onboarder (stable) | Formats and rules |

Full format details: `/meta/CONVENTIONS.md`.

## Rules for changes

- **Never edit an accepted ADR.** If a decision changes, write a new ADR that supersedes the old one.
- **Never silently edit `VISION.md` or `INVARIANTS.md`.** Vision shifts are ADR-worthy events.
- **Check `INVARIANTS.md` before significant changes.** If a change violates an invariant, surface that — don't quietly document it.
- **Rewrite `ARCHITECTURE.md` in place** when it becomes wrong. Do not append "UPDATE:" annotations.

## Tech stack

<!-- Fill this with the actual stack. Keep it factual. Omit marketing language. -->

{TECH_STACK}

## Build, test, run

<!-- Short commands agents can use. Omit if not applicable yet. -->

{BUILD_TEST_RUN_OR_OMIT}
