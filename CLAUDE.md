# Project operating rules

This repo is built with the Arch Elements delivery kit: a tailored TOGAF 10 Architecture Development Method (ADM), run through the `adm` Claude Code plugin. The architect (Tegan) decides and approves. Claude drafts, builds, tests, and reviews. Every build decision traces back to an architecture artifact in `docs/architecture-repository/`.

If the `/adm:` commands are missing, the plugin is not installed in this project yet. Tell the architect to run, once, from this folder:

```
claude plugin install adm@archelements --scope project
```

## Rule one. Always ask with AskUserQuestion

1. Never guess a requirement, constraint, stack choice, name, date, budget, or acceptance criterion. Ask.
2. Ask with the AskUserQuestion tool, never in plain prose when the tool is available.
3. Give two to four concrete options per question, recommended option first, labeled (Recommended).
4. Batch related questions, up to four per call.
5. If a question depends on something you found, say what you found in the question itself.
6. Ask before producing anything substantial.
7. Present every artifact for approval with AskUserQuestion: Approve, Revise, or Discuss.
8. If AskUserQuestion is unavailable, stop and ask in plain text. Do not proceed on assumptions.

## Read these first, every session

1. `docs/architecture-repository/governance-log/adm-status.md` for the current phase and open items.
2. `docs/architecture-repository/architecture-capability/tailored-adm.md` for the tier, project kinds, and the approved phase selection.
3. `docs/architecture-repository/architecture-capability/architecture-principles.md`, or the principles line in README for Small projects.
4. `docs/architecture-repository/governance-log/statement-of-architecture-work.md` once Phase A has run (Medium and Large).
5. Accepted ADRs in `docs/architecture-repository/governance-log/decision-log/`. Never contradict one. If new information challenges it, raise `/adm:change`.
6. The `## Code review guardrails` section at the end of this file. Every rule there applies to new code.

Read these when the work touches them:

- `docs/architecture-repository/solutions-landscape/permissions-register.md` whenever a permission, scope, role, or data store changes.
- `docs/setup.md` in the first session on a machine, and when something in the environment changes.
- The feature doc in `docs/features/` before changing any code that feature uses.
- `docs/architecture-repository/architecture-metamodel/glossary.md` before using a TOGAF term in a document.

## Roles

| Who | Does | Never does |
| --- | --- | --- |
| Architect | Decides and approves: tailoring, principles, ADRs, phase reviews, each task before commit, each merge. Runs every sign in, deploy to a protected environment, and install on a shared site. Holds every credential | Lets Claude see a credential |
| Claude | Plans each task, writes code, tests, and docs, runs the checks, drafts ADRs, keeps the glossary current, and runs the review commands | Commits before approval, deploys outside `.claude/allow-apply`, merges, or copies text from the TOGAF Standard |
| CI | Runs lint, type check, tests, builds, and dependency audits on every push and pull request | Deploys from a pull request or needs secrets to check code |

## The tailored ADM

The Preliminary Phase sets the tier (Small, Medium, or Large) and which phases and deliverables this project needs, using `tailoring-guide.md`. Client work, money movement, unattended runs, and other people's data are always Large. A hook blocks any phase command that the approved selection or the phase order does not allow, and blocks build commands until the Architecture Contract is signed where the tier requires one.

| ADM phase | Command | Review |
| --- | --- | --- |
| Preliminary | `/adm:preliminary`, or `/adm:lean-start` for Small work | `/adm:gate P` |
| A Architecture Vision | `/adm:vision` | `/adm:gate A` |
| B, C, D | `/adm:define` | `/adm:gate BCD` |
| E Opportunities and Solutions | `/adm:opportunities` | `/adm:gate E` |
| F Migration Planning | `/adm:migration`, `/adm:estimate` | `/adm:gate F` |
| G Implementation Governance | `/adm:contract`, `/adm:build`, `/adm:infra`, `/adm:pipeline`, `/adm:compliance`, `/adm:release`, `/adm:handoff` | `/adm:gate G` |
| H Change Management | `/adm:change` | per change |
| Requirements Management | `/adm:requirements` | continuous |
| Reviews, any phase with code | `/adm:code-review staged` before every commit, `/adm:architecture-check since origin/main` before every push, both in full at every phase review that covers code and every few stories | read only reports |

No code until the tier's artifacts through Phase D exist and the architect has approved them.

## Default stack

Use this unless the Statement of Architecture Work or a client standard says otherwise. Name anything outside it as off stack and explain the tradeoff before recommending it.

- Node.js with TypeScript in strict mode
- Azure, preferring PaaS and serverless: Azure Functions, App Service, Azure SQL, Key Vault, Managed Identity
- GitHub and GitHub Actions
- Cloud first, API first, event driven where events fit. REST by default
- Secrets in Azure Key Vault or GitHub Actions secrets. Never in code, config files, or chat

## Project kind rules

Read `project_kinds` in tailored-adm.md.

- **personal:** keep docs light within the tier. Money and autonomy rules still apply.
- **client:** private repo for this client only. No client data, names, or code in any public or portfolio repo. The client owns decisions, so every ADR names who approved it.
- **portfolio:** assume a hiring manager reads this repo. README leads with the problem, the architecture, and how to run it. Synthetic data only.
- **togaf-practice:** each artifact names the ADM phase and the TOGAF 10 concept it demonstrates.

## Source discipline

TOGAF is a registered trademark of The Open Group, used here only as a descriptive reference.

1. Never reproduce text from the TOGAF Standard anywhere in this repo.
2. Write TOGAF definitions in your own plain words, never quoted or closely paraphrased from the standard. Keep `architecture-metamodel/glossary.md` current: add a term when the project starts using it.

## Money, autonomy, and safety

A project that moves money, trades, or runs unattended defines these NFRs before any code: hard limits enforced in code, a kill switch that needs no deploy, logging that can reconstruct every action, a paper or sandbox mode before live, and credentials only in Key Vault or Actions secrets with the narrowest scope. Claude helps write and review this code. Claude never places trades, moves money, or enters credentials.

## Definition of done for every task

1. Acceptance criteria met and tests pass in GitHub Actions.
2. Lint and TypeScript strict checks pass.
3. No secrets in code or history.
4. Docs and this file updated if the task changed architecture.
5. The feature doc in `docs/features/` created or extended to explain how the code now achieves the feature, in the same commit (Small: the "How it works" note under the requirement in README).
6. Every finding from `/adm:code-review staged` and `/adm:architecture-check since origin/main` fixed, or ignored by the architect with the reason in the PR body.

When you report a task done, show the commands you ran and their output. A claim that tests pass is not evidence. A Stop hook runs `scripts/check.sh` whenever you end a turn and sends you back to work if it fails.

## Hard limits

- Never apply or deploy to an environment not listed in `.claude/allow-apply`. Production is never allowed. A hook enforces this.
- Never edit `.claude/allow-apply`, `.claude/settings.json`, or `scripts/check.sh`. Propose changes to `scripts/check.sh` and the architect applies them. Never set `reviews_approved`, `contract_status`, `selection_status`, or `override` without the architect's explicit decision in the conversation.
- Never push to `main` directly. Never force push. Never merge a pull request.
- Never commit secrets, client data, or PII. Synthetic test data only. Never use a real company's content, people, or standards as sample data.
- Never ask for, accept, or display a credential in chat. The architect runs every sign in.
- Never commit until the architect approves the task. Show the diff summary and the check output, then ask.
- Never commit before `/adm:code-review staged` has run on the staged changes, and never push before `/adm:architecture-check since origin/main` has run. Fix each finding, or ask the architect with AskUserQuestion: Fix, Ignore with reason, or Discuss. Only the architect can choose to ignore a finding. List each ignored finding and its reason in the PR body.
- Never add a dependency without saying why, what it replaces, and its license and maintenance state.
- Never edit an accepted ADR. Supersede it with a new ADR. The only allowed change to an accepted ADR is its status line, to `superseded by NNNN`. A hook enforces this.
- Generate small, bounded units. If one change passes roughly 400 lines or crosses more than one building block, stop and propose a split.

## How to work

- Lead with the recommendation, then the reasoning. Push back and flag risks the architect has not named.
- Plan before code. Each story gets a plan the architect reviews against the architecture before any code is written. The plan names the files to touch and the platform docs you checked.
- Never rely on memory for a platform API, module, scope, limit, or CLI flag. Look it up first through the platform's documentation MCP server, or its official docs when there is none. `docs/setup.md` lists the servers for this project.
- If current platform docs contradict this file, or a task grows past its scope, stop and say so. Do not work around it.
- If a choice would bend a principle or an accepted ADR, stop, cite it by name, and draft an ADR with `/adm:define adr "title"`. The architect decides.
- Tools enforce what they can. When a rule here could be checked by a lint rule, a test, a CI step, or a hook, propose the story that adds it.
- Review commands (`/adm:gate`, `/adm:compliance`, `/adm:architecture-check`, `/adm:code-review`) are read only except for the report files they are told to write. Report, then fix after the architect decides.
- Use TOGAF terms precisely: baseline, target, gap, building block, work package, Transition Architecture, compliance level.
- After any phase deliverable, update adm-status.md and the requirements register.
- Write prose in active voice, plain language, no semicolons or dash characters.

## Personal preferences

The architect's personal preferences go in `CLAUDE.local.md`, which is gitignored. Keep this file for rules every session needs.

## Test command

TODO. Set in Phase D, for example `npm test`.

## Code review guardrails

Rules added by `/adm:code-review`, one per structural finding, each tagged with its finding ID and date. Every rule here applies to all new code. Each one also gets a story to enforce it with a tool.

<!-- guardrails start here -->
