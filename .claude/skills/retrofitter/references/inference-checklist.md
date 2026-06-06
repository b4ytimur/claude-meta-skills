# Inference Checklist

Signals to examine when retrofitting a repo, in rough order of reliability. Use this as a mental checklist during Step 1 (Survey) before drafting anything.

## High-confidence signals (treat as facts unless contradicted)

### Tech stack
- `package.json`, `Cargo.toml`, `pyproject.toml`, `go.mod`, `Gemfile`, `pom.xml`, etc. Languages, frameworks, major dependencies. Near-certain.
- Dockerfiles and compose files: deployment shape, runtime dependencies.
- CI config (`.github/workflows/`, `.gitlab-ci.yml`, `circleci/config.yml`): build and release process.

### Structure
- Top 2–3 levels of the directory tree: building blocks, boundaries.
- Entry points (`main.*`, `index.*`, `cmd/`, `bin/`): what the project *is*, operationally.
- Test structure: what's considered worth testing, often reveals what the core abstractions are.

### License and governance
- `LICENSE`: open-source posture. Restrictive licenses sometimes indicate commercial intent or specific distribution constraints.
- `CODEOWNERS`, `CONTRIBUTING.md`: team structure, contribution model.

## Medium-confidence signals (propose, ask user to confirm)

### Stated vision
- `README.md`, especially the first paragraph and any "About," "Goals," or "Philosophy" section. The explicit story the project tells about itself.
- Project website, if linked. Often more marketing-polished than accurate.
- Docstrings and module-level comments in core files: how the authors describe their own intentions.

### Core use case
- The most-exercised code paths (largest test files, most-imported modules).
- Example/demo directories: what the authors chose to show newcomers.
- Main README examples: the "here's what this is for" section.

### Architectural patterns
- Module organization: layered, feature-sliced, hexagonal, etc. Often implicit but visible.
- Shared utilities versus feature modules: what the project treats as cross-cutting.
- The shape of the tests (unit-heavy, integration-heavy, e2e-heavy): what the team trusts.

## Low-confidence signals (use as hints, flag for user review)

### Implicit invariants
- **What the project conspicuously has NOT done**: features repeatedly requested and declined, dependencies never added, platforms never supported. Often the strongest invariant signal.
- Closed issues labeled `wontfix`, `out-of-scope`, `invalid`: explicit decisions to not do things.
- PR discussions where architectural boundaries were defended.
- Repeated phrases in commit messages or PR descriptions ("we don't," "this isn't meant to").

### Non-goals
- Comparative positioning in the README ("unlike X, this doesn't Y").
- Absence of entire feature categories that competitors have.

### History and rationale
- Git log patterns: major refactors, renames, dependency swaps. Each tells a story you may want to backfill as a retrofit ADR.
- Commit messages from the original project author or maintainers, especially around big changes.

## Signals worth noting but not overweighting

### Documentation claims
Docs can lie — sometimes they describe what the authors *meant* to build, not what they built. When docs and code disagree, trust the code for the retrofit, and flag the disagreement to the user.

### Issues and discussions
A loud feature request on GitHub that's been declined three times is an implicit invariant. A loud feature request that's been "accepted and prioritized" for two years is probably just blocked — don't interpret it as vision.

### External content
Blog posts, conference talks, tweets: useful context, but don't retrofit invariants from them. The retrofit's source of truth is the code and the repo's own written artifacts.

## How to weight conflicts

When signals contradict each other:

1. **Code wins over prose** for what the project IS. The code is what runs; docs can drift.
2. **Prose wins over code** for what the project is FOR. The code tells you mechanism; docs tell you intent.
3. **Recent wins over old**. A two-year-old design doc describing the original plan is less reliable than last month's PR discussions about architecture.
4. **Consistent wins over one-off**. A pattern that appears across many files is an invariant; a unique occurrence in one file is an exception, not a rule.

When you can't resolve a conflict: flag it in the retrofit report and ask the user. Do not silently pick a side.

## What NOT to infer

- **Roadmap**: not your job. If the user wants to capture roadmap, that's a separate artifact, not part of `/meta`.
- **Team process** (how the team works, how they review PRs, how they release): out of scope. These belong in `CONTRIBUTING.md` or similar if anywhere.
- **Feature-level decisions** from the code: individual feature choices are commit-log material. Only the structurally significant decisions are ADR-worthy, and even those, only backfill if the user agrees.
