# Architecture Decision Records

This directory holds the project's decision log. Each file records one architecturally-significant decision in the Nygard ADR format. Format details live in `/meta/CONVENTIONS.md`.

Accepted ADRs are immutable. If a decision changes, write a new ADR that supersedes the old one — do not edit the old one except to update its Status field.

## Status

| # | Title | Status | Date |
|---|-------|--------|------|
| [0001](0001-record-architecture-decisions.md) | Record architecture decisions | Accepted | {YYYY-MM-DD} |

<!--
Add a row for each new ADR as it is created. When an ADR is superseded, update its status
cell to "Superseded by NNNN" with a link. Keep the table sorted by ADR number ascending.
-->

## How to write a new ADR

1. Find the highest existing ADR number and add 1. Zero-pad to four digits.
2. Copy the template from the Documenter skill's `references/adr-template.md`.
3. Fill in Context, Decision, Consequences, and Alternatives Considered. The last section is not optional.
4. Add a row to the status table above.
5. If this ADR supersedes a prior one, update the prior ADR's Status field and this table's row for it.
