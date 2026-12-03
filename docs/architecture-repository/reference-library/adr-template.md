# ADR NNNN: Title

- status: proposed   <!-- proposed | accepted | superseded by NNNN -->
- date: YYYY-MM-DD
- deciders: architecture board
- ADM phase: B | C | D | E | F | H
- requirements: REQ-...
- supersedes: none   <!-- or the ADR number this one replaces -->

Once accepted, this file is never edited. A later change gets a new ADR that supersedes this one. The only allowed edit is the status line, to `superseded by NNNN`. A hook blocks every other edit, and `/adm:architecture-check` checks the git history.

## Context

The forces at play, the requirements and constraints that apply.

## Options considered

| Option | Pros | Cons | Cost | Fit with principles and standards |
| --- | --- | --- | --- | --- |
| A | | | | |
| B | | | | |

## Decision

The choice, in one or two sentences.

## Principles

| Principle | Serves or strains | How |
| --- | --- | --- |
| PRN-.. | serves | |

## Consequences

What becomes easier, what becomes harder, and what we must now do.

## Revisit when

The signals that should reopen this decision, each one checkable. For example: monthly cost passes a figure, a second consumer of the interface appears, or the platform deprecates the API. `/adm:architecture-check` looks for each one.
