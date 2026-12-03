# Implementation and Migration Plan

> Phase F. Drafted by `/adm:migration`. The work package backlog below drives Phase G.

## 1. Approach

TODO. Delivery approach, environments, cutover or migration strategy, rollback position.

## 2. Work package sequence

| Order | WP | Transition Architecture | Value | Risk | Effort |
| --- | --- | --- | --- | --- | --- |

## 3. Cost and value

| WP | Build effort | Run cost change | Value realized |
| --- | --- | --- | --- |

## 4. Risks

| Risk | Impact | Mitigation | Owner |
| --- | --- | --- | --- |

## 5. Features

A feature is one capability a user or operator would name, such as "forward a receipt" or "monthly export". One feature has one or more stories, and its stories can sit in different work packages. Each feature gets one document in `docs/features/`, which `/adm:build` creates with the first story and extends with each later one.

| Feature | Name | Stories | Requirements | Doc |
| --- | --- | --- | --- | --- |
| FEAT-01 | TODO | STORY-01.1 | REQ-... | `docs/features/FEAT-01-<slug>.md` |

## 6. Work package backlog

Format for every work package. Story level AC in Given, When, Then form. Task level AC names the test or command that proves it. Every story names its feature.

```
## WP-01 <name>   (TA-1, closes GAP-D-01, GAP-C-APP-02)

### STORY-01.1 <title>
As a <role>, I want <capability>, so that <outcome>.
Feature: FEAT-02
Requirements: REQ-004, REQ-011

Story acceptance criteria
- AC1 Given ..., when ..., then ...

Tasks
- TASK-01.1.1 <title>
  - AC: <verifiable check naming the test or command>

Depends on: STORY-..
Size: S | M   (L means split)
Ticket: <key once pushed>
```

<!-- backlog starts here -->
