# Tailoring guide

How the Preliminary Phase decides the size tier and which ADM phases and deliverables a project needs. `/adm:preliminary` (or `/adm:lean-start` for Small work) follows this guide, proposes a selection, and the architect approves it with AskUserQuestion. The result goes in `tailored-adm.md`.

## 1. Size tiers

| Tier | What it covers |
| --- | --- |
| Small | A script, a single function, a utility, or a weekend build. One person, under a week, no money movement, no other users |
| Medium | A working app or service with its own data, an integration, or anything public on GitHub. One to four weeks |
| Large | Client work, anything that moves money or touches financial accounts, anything with other users or personal data, or anything running unattended on a schedule |

### Forced Large

These make a project Large whatever the score or code size. Check them first.

- Arch Elements client work
- Moves money, trades, or touches a financial account
- Runs unattended or autonomously, including on a schedule
- Handles another person's data, or has users other than the architect

### Score to confirm the tier

When nothing forces Large, score six criteria from 1 to 3 with evidence. The total suggests the tier. The architect confirms it. Where evidence is thin, score high and say so.

| Criterion | 1 | 2 | 3 |
| --- | --- | --- | --- |
| Size | Under 1 person week | 1 to 4 person weeks | Over 4 person weeks |
| Business change | No process or role change | One team's process | Cross team, role, or org change |
| Integration complexity | 0 external systems | 1 to 3 systems | 4 or more, or a core system of record |
| Data sensitivity and regulation | No personal data | Confidential data | Personal or regulated data (forces Large) |
| Governance expectation | Personal build | Public portfolio repo | Client or formal EA board (forces Large) |
| Cost of a wrong decision | Easy to reverse | Weeks to reverse | Contractual, financial, or safety impact |

| Tier | Total |
| --- | --- |
| Small | 6 to 8 |
| Medium | 9 to 13 |
| Large | 14 to 18, or any forced Large trigger |

The thresholds are starting points, not measured values. After each project, compare what the tier selected with what the work really needed and adjust this file.

## 2. Phases and artifacts by tier

Levels: include means the full deliverable with its own review, light means the short version named here, skip means no deliverable with the reason recorded.

| Phase | Small | Medium | Large |
| --- | --- | --- | --- |
| Preliminary | light: principles line in README | light: principles section in the Architecture Vision | include: Architecture Principles document |
| A Architecture Vision | light: one paragraph in README | include: Architecture Vision | include: Architecture Vision plus stakeholder map |
| Requirements Management | light: requirements checklist in README | include: requirements register with NFRs | include: register, NFRs, and traceability |
| B Business | skip | light: short capability list | include: capability map and value stream |
| C Data and Application | skip | light: data model and component list | include: data model, application diagram, interfaces |
| D Technology | light: stack line in README | light: hosting and deployment notes | include: Technology Architecture |
| E Opportunities and Solutions | skip | light: build options compared in an ADR | include: options analysis and roadmap |
| F Migration Planning | skip | light: milestone list with the story backlog | include: release plan with Transition Architectures |
| G Implementation Governance | light: self review at PR | light: self review against principles at PR | include: Architecture Contract and a Compliance Assessment per release |
| H Change Management | skip (retailoring only) | light: ADR for each change | include: change log and ADR for each change |

## 3. The fixed minimum per tier

| Tier | Never skipped |
| --- | --- |
| Small | README with principles line, vision paragraph, requirements checklist with acceptance criteria, stack line. Self review at every PR |
| Medium | Statement of Architecture Work, requirements register, ADRs, Architecture Contract (light), self review against principles at every PR |
| Large | Statement of Architecture Work, requirements register with traceability, ADRs, Architecture Contract, Compliance Assessment per release, change log |

## 4. Rules that apply after the tier

- **Code waits for approval through Phase D.** No code until the tier's artifacts through Phase D exist and the architect has approved them.
- **Stories need acceptance criteria.** Medium and Large build from the backlog in the Implementation and Migration Plan. Small builds from the requirements checklist in README, where each item carries its own acceptance criteria.
- **Money, autonomy, and other people's data.** Any project that moves money, trades, or runs unattended must define these NFRs in the Architecture Requirements Specification before any code:
  1. Hard limits on amount, frequency, and allowed instruments, enforced in code.
  2. A kill switch the architect can trigger without a deploy.
  3. Logging of every action with enough detail to reconstruct it.
  4. A paper or sandbox mode that runs before live mode.
  5. Credentials stored only in Key Vault or Actions secrets, with the narrowest scope the provider allows.
- **Phase H for retailoring.** Changing the selection always goes through `/adm:change "retailor: ..."`, even on Small.
- **A skipped domain still records its requirements** in the register or the README checklist.
- **A light phase can share its review** with the next held review.

## 5. Project kinds

A project can be more than one kind. The kind changes visibility, ownership, and documentation.

| Kind | Rules |
| --- | --- |
| Personal build | Keep docs light within the tier. Money and autonomy rules still apply |
| Arch Elements client work | Forces Large. Separate private repo per client. Never put client data, names, or code in a public or portfolio repo. The client owns decisions, so every ADR names who approved it. Ask for the client's standards and stack before using defaults |
| Portfolio and job search demo | Assume a hiring manager reads the repo. README leads with the problem, the architecture, and how to run it. Show the ADM artifacts. Synthetic data only |
| TOGAF practice | Each artifact names the ADM phase and the TOGAF 10 concept it demonstrates |

## 6. Default state lines per tier

| Tier | reviews_held | contract_required |
| --- | --- | --- |
| Small | P | no |
| Medium | P, A, BCD, F | yes |
| Large | P, A, BCD, E, F, G (B, C, D separate when a client EA board expects it) | yes |
