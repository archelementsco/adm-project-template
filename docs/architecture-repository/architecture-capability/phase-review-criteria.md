# Phase review criteria

`/adm:gate <phase>` checks every item that applies under the approved tailoring. Criteria for skipped deliverables drop out. Light deliverables are checked against their light version. Floor deliverables are always checked in full. The reviewer subagent marks each one met, not met, or not applicable with evidence. The architecture board (the architect, or the client approver named in tailored-adm.md) decides.

## P Preliminary

- tailored-adm.md has no TODO and states tier, project_kinds, bcd_mode, and architecture_board
- Project kinds recorded. Forced Large triggers checked and recorded
- Tier confirmed by the architect, with the score and evidence when nothing forced Large
- Every phase and deliverable has a level, an artifact, and a reason that matches the tier column in tailoring-guide.md, or an explained departure
- The tier's fixed minimum is present (tailoring guide section 3)
- reviews_held and contract_required match the tier
- Money, autonomy, and safety NFRs marked include when the project moves money or runs unattended
- For client work: private repo, client approver named, client standards loaded
- Phase reviews table names which review covers each included or light phase
- Architecture Principles adopted or replaced by client principles, with conflicts resolved
- Standards Information Base holds the client's mandated standards, if any
- For client work, permission for code and data to flow through Claude is recorded, with the zero data retention position
- For Small: README has the principles line, vision paragraph, requirements checklist with acceptance criteria, and stack line
- Principles have checkable Implications and a first self assessment (Large), or the README principles line names how each one is checked (Small and Medium)
- `docs/setup.md` lists the toolchain, Claude Code tooling, and platform documentation servers, each with a verify command
- Glossary present. Every definition is the architect's own or still `TODO(developer)`. No text from the TOGAF Standard anywhere in the repo

## A Architecture Vision

- Request for Architecture Work captured
- Stakeholders mapped with concerns and the views that address them
- Drivers and goals have IDs and measurable KPIs
- Scope states breadth, depth, time period, and architecture domains
- Baseline and target summarized at a high level in the Architecture Vision
- Constraints and assumptions recorded in the requirements register
- Statement of Architecture Work has scope, approach, deliverables, plan, risks, acceptance criteria, and sponsor approval

## BCD Business, Information Systems, Technology (or B, C, D separately)

- Each domain has baseline, target, and a gap analysis with GAP IDs
- Every requirement in the register traces to at least one ABB or is explicitly deferred
- Data entities have owner, classification, and retention
- Application interfaces have contracts drafted in `contracts/`
- Technology target follows the cloud adapter, or departures have ADRs
- Architecture Requirements Specification has measurable non functional requirements with verification methods
- One ADR per significant decision, each naming the principles it serves or strains and when to revisit it
- Every permission, scope, role, and data store in the target has a row and a reason in the permissions register
- Security reviewer finds no high findings open
- Cost estimate per environment with assumptions

## E Opportunities and Solutions

- All gaps consolidated and grouped into work packages
- Every ABB has a reuse, buy, build decision and a candidate SBB
- Transition Architectures defined, each delivering measurable value
- Dependencies, risks, and interoperability requirements recorded
- Draft Architecture Roadmap exists

## F Migration Planning

- Work packages prioritized by value, risk, and dependency
- Implementation and Migration Plan has stories with story level AC in Given, When, Then form
- Every task has task level AC that a test or command can verify
- Every non functional requirement maps to at least one story
- Every story names one feature, and the Features table lists each feature with its stories and requirements
- Platform work (environments, pipeline, observability) is in the plan and early
- Architecture Roadmap finalized

## G Implementation Governance (close)

- Architecture Contract signed by the architect, and by the client approver for client work
- Every work package has a Compliance Assessment at Conformant or Fully conformant, or an approved dispensation
- Acceptance testing and the go live checklist are recorded in `governance-log/releases/` for each environment released
- Environments deployed through the pipeline with no manual steps
- Runbook and handoff pack complete
- Solutions Landscape updated with deployed SBBs
- `scripts/check.sh` passes for the tier, with the output in the review
- The latest `/adm:architecture-check` is no older than the last merged work package and has no Violated or Strained, unrecorded verdict open without an approved route
- No accepted ADR was edited after acceptance, except to mark it superseded
- Every structural finding from `/adm:code-review` has a guardrail in CLAUDE.md and a story to enforce it, done or planned
- Principles self assessment updated
- Every built feature has a feature doc in `docs/features/` that matches the code, listed in the index (Small: a "How it works" note under each built requirement)

## Compliance levels for /adm:compliance

Use the TOGAF levels.

| Level | Meaning |
| --- | --- |
| Irrelevant | No features in common with the architecture specification |
| Consistent | Common features match the specification, but some specified features are missing and some unspecified features are present |
| Compliant | Some features not implemented, but everything implemented matches the specification |
| Conformant | All specified features implemented, plus some not in the specification |
| Fully conformant | Full correspondence between specification and implementation |
| Non conformant | Implemented features contradict the specification |

A work package closes at Fully conformant or Conformant. Conformant also needs each extra feature either removed or covered by an approved change request. Compliant and Consistent mean specified features are missing, so the work package stays open until they are built, or the board moves them to another work package through `/adm:change`, or the board grants a dispensation. Non conformant always blocks.
