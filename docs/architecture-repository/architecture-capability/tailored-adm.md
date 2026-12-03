# Tailored ADM

Decided in the Preliminary Phase by `/adm:preliminary` or `/adm:lean-start`, using `tailoring-guide.md`. Approved by the architect at `/adm:gate P`. Claude reads this every session, and a hook checks it before every phase command.

## Settings

- project_kinds: TODO            <!-- one or more of: personal, client, portfolio, togaf-practice -->
- tier: TODO                     <!-- small | medium | large -->
- forced_large: TODO             <!-- none, or which trigger: client, money, autonomous, others-data -->
- scope_level: solution
- bcd_mode: combined             <!-- combined | separate -->
- architecture_board: architect  <!-- for client work, name the client approver too -->
- client_framework: none
- selection_status: proposed     <!-- proposed | approved. The hook blocks later phase commands until approved -->
- reviews_held: TODO             <!-- in order, from tailoring-guide.md section 6. The hook reads this -->
- contract_required: TODO        <!-- yes | no. no only for Small. The hook reads this -->

## Scoring

| Criterion | Score | Evidence |
| --- | --- | --- |
| Size | TODO | |
| Business change | TODO | |
| Integration complexity | TODO | |
| Data sensitivity and regulation | TODO | |
| Governance expectation | TODO | |
| Cost of a wrong decision | TODO | |
| Total and suggested tier | TODO | |

## Phase selection

| Phase | Level | Artifact | Reason |
| --- | --- | --- | --- |
| Preliminary | TODO | | |
| A Architecture Vision | TODO | | |
| B Business | TODO | | |
| C Data | TODO | | |
| C Application | TODO | | |
| D Technology | TODO | | |
| E Opportunities and Solutions | TODO | | |
| F Migration Planning | TODO | | |
| G Implementation Governance | TODO | | |
| H Change Management | TODO | | |
| Requirements Management | TODO | | |

## Deliverable selection

| Deliverable | Phase | Level | Reason |
| --- | --- | --- | --- |
| README architecture sections (Small) | P to D | TODO | |
| Request for Architecture Work | P | TODO | |
| Architecture Principles | P | TODO | |
| Statement of Architecture Work | A | TODO | |
| Architecture Vision | A | TODO | |
| Stakeholder map | A | TODO | |
| Requirements register | RM | TODO | |
| ADD Business section | B | TODO | |
| ADD Data section | C | TODO | |
| ADD Application section | C | TODO | |
| ADD Technology section | D | TODO | |
| Architecture Requirements Specification | B, C, D | TODO | |
| Money, autonomy, and safety NFRs | B, C, D | TODO | Required when forced_large is money or autonomous |
| API and event contracts | C | TODO | |
| ADRs | all | TODO | |
| Building block catalog | E | TODO | |
| Architecture Roadmap | E, F | TODO | |
| Implementation and Migration Plan | F | TODO | |
| Architecture Contract | G | TODO | |
| Compliance Assessments | G | TODO | |
| Release record | G | TODO | |
| Change log and Change Requests | H | TODO | |
| Runbook and handoff pack | G | TODO | |
| Glossary, definitions by the architect | P | TODO | |
| Setup guide with verify commands | P | TODO | |
| Permissions register | C, D, G | TODO | |
| Architecture checks | G | TODO | |
| Code reviews with guardrails | G | TODO | |
| Feature docs, one per feature | F, G | TODO | Small: How it works note per README requirement |

## Phase reviews

| Review | Covers | Held |
| --- | --- | --- |
| P | Preliminary, including this selection | yes |

## Changing the selection

Raise it with `/adm:change "retailor: <what and why>"`. The architect approves, and this file is updated with the date and reason below.

| Date | Change | Reason | CR |
| --- | --- | --- | --- |
