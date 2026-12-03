# Glossary

TOGAF is a registered trademark of The Open Group. This repo uses TOGAF terms only as a descriptive reference.

## Source discipline

1. No text from the TOGAF Standard is reproduced anywhere in this repo. Every definition below is written in plain words for this kit, not quoted or closely paraphrased from the standard.
2. Claude keeps this glossary current. When a project starts using a new term, Claude adds it in its own words with how the project uses it, and mentions the addition in the phase summary.
3. Keep each definition to one or two sentences. Where a project uses a term more narrowly than the kit does, say so in the third column.

## Terms

| Term | Definition | How this project uses it |
| --- | --- | --- |
| Architecture Development Method (ADM) | The repeatable cycle of phases used to plan, define, govern, and change an architecture, from setting up the practice through to managing change after delivery | The tailored phase sequence in `architecture-capability/tailored-adm.md` |
| Preliminary Phase | The setup work before an architecture cycle starts: who decides, which principles apply, and how the method is tailored for this work | `/adm:preliminary` or `/adm:lean-start` |
| Architecture Vision | A short, high level picture of the problem, the target, the value it brings, and who cares, used to win agreement to proceed | `architecture-landscape/architecture-vision.md` |
| Request for Architecture Work | The request that starts an architecture cycle, saying what the sponsor wants and why | `governance-log/request-for-architecture-work.md` |
| Statement of Architecture Work | The agreed scope, approach, deliverables, plan, and acceptance criteria for the architecture work, signed off by the sponsor | `governance-log/statement-of-architecture-work.md` |
| Stakeholder and concern | A stakeholder is anyone with an interest in the outcome. A concern is something that matters to them and that the architecture must address | The stakeholder table in the Architecture Vision |
| Architecture Principle | A lasting rule that guides decisions, written with a statement, the reason for it, and what it means in practice | `architecture-capability/architecture-principles.md` |
| Baseline Architecture | How things are today, before the change | The baseline sections of the ADD |
| Target Architecture | How things should be once the change is delivered | The target sections of the ADD |
| Gap analysis | Comparing baseline and target to list what must be added, changed, or retired | GAP IDs in the ADD |
| Architecture Building Block | A capability the solution needs, described without naming a product or implementation | ABB rows in `solutions-landscape/building-blocks.md` |
| Solution Building Block | A concrete product, service, or component chosen to deliver an Architecture Building Block | SBB rows in `solutions-landscape/building-blocks.md` |
| Architecture Definition Document | The main design document, holding the baseline, target, and gaps for each architecture domain | `architecture-landscape/architecture-definition-document.md` |
| Architecture Requirements Specification | The measurable requirements the implementation must meet, including non functional and interoperability requirements | `architecture-requirements-repository/architecture-requirements-specification.md` |
| Requirements Management | The continuous work of capturing requirements, tracing them through design to tests, and handling their changes in every phase | `/adm:requirements` and the requirements register |
| Work package | A bounded set of work that closes named gaps and delivers something that can be tested | WP IDs in the Implementation and Migration Plan |
| Transition Architecture | An intermediate, useful state between baseline and target, delivered on the way to the full target | TA IDs in the Architecture Roadmap |
| Architecture Roadmap | The ordered list of work packages and transition states that moves from baseline to target | `architecture-landscape/architecture-roadmap.md` |
| Implementation and Migration Plan | The detailed delivery plan: sequence, cost, risk, and the story backlog | `architecture-landscape/implementation-and-migration-plan.md` |
| Implementation Governance | Making sure what gets built matches the approved architecture, through contracts, reviews, and compliance checks | Phase G commands, `/adm:compliance`, `/adm:architecture-check` |
| Architecture Contract | The agreement between the architecture owner and the delivery team on what will be built, against which baseline, and to what standard | `governance-log/architecture-contract.md` |
| Compliance and conformance levels | A graded scale describing how closely an implementation matches its architecture specification, from unrelated through to a full match, plus a level for contradicting it | The levels `/adm:compliance` assigns, listed in `phase-review-criteria.md` |
| Dispensation | An approved, recorded exception that lets work proceed even though it does not fully conform, usually with conditions or a time limit | Overrides and dispensations in `governance-log/adm-status.md` |
| Architecture Board | The person or group that makes and approves architecture decisions | `architecture_board` in tailored-adm.md |
| Architecture Change Management | Handling changes after delivery by judging their size and sending each one to the right place: a simple update, a partial rework, or a new cycle | `/adm:change` and change requests |
| Architecture Repository | The organized store of every architecture artifact, decision, and record | `docs/architecture-repository/` |
| Standards Information Base | The collection of standards the architecture must follow, such as platform rules, engineering practices, and client mandates | `standards-information-base/` |
| Governance Log | The record of governance activity: decisions, reviews, contracts, compliance results, and change requests | `governance-log/` |
| Capability | Something the business is able to do, independent of who does it or how | Capabilities in the Vision and the ADD Business section |
| Value stream | The end to end series of steps that delivers value to a stakeholder | The ADD Business section, Large tier |
