# FEAT-NN Feature name

- stories: STORY-..   <!-- every story built for this feature, in order -->
- requirements: REQ-..
- building blocks: ABB-.., SBB-..
- ADRs: ADR-..
- last updated: YYYY-MM-DD, by STORY-..

> Written by `/adm:build` with the feature's first story and extended by each later story. Write for a developer who has never seen this code. Describe the code as it is in this commit, not as it was planned. Every file and function named here must exist. `/adm:architecture-check` checks that.

## What it does

Two or three sentences: what the feature does, for whom, and the outcome they get.

## Acceptance criteria met

| Story | AC | Test that proves it |
| --- | --- | --- |
| STORY-.. | AC1 Given ..., when ..., then ... | `path/to/test.ts` test name |

## How the code achieves it

### Flow

The path a request or event takes through the system, step by step, from the trigger to the result. Use a sequence diagram when more than two components take part.

```mermaid
sequenceDiagram
  actor User
  User->>Component: TODO
```

### Key code

| File | Function or module | Role in the feature |
| --- | --- | --- |
| `src/..` | | |

### Data

What the feature reads and writes, where it lives, and its classification. Name the permissions it relies on by their ID in the permissions register.

| Store or entity | Read or write | Classification | Permission |
| --- | --- | --- | --- |

### Design choices

Why the code is shaped this way: the principles and ADRs that apply, and choices a reader might question. Link the ADRs rather than repeating them.

### Failure handling

What happens on invalid input, a timeout, a duplicate, or a failure in a dependency, and where that is handled in the code.

## How to verify it

1. Automated: the test command and the tests that cover this feature.
2. By hand: steps a person can follow against a dev or local environment, with the expected result.

## Limits and known gaps

What the feature does not do yet, deferred AC, and open debt with its story or CR.

## Change history

| Date | Story or CR | Change |
| --- | --- | --- |
