# Architecture Principles

Default principles for Arch Elements engagements, in the format of name, statement, rationale, and implications. During the Preliminary Phase, adopt client principles first and keep these only where the client has none. Eight to ten principles is the target.

Write each Implication as a rule someone can check: name what to look for and where. `/adm:architecture-check` takes the Implications one by one and gives each principle a verdict. A CLAUDE.md rule that applies a principle names it, for example "(PRN-06 Secure by design)".

## PRN-01 Reuse before buy before build

- Statement: Use an existing building block first, then a commercial or managed service, and build custom only when neither fits.
- Rationale: Custom code carries the highest lifetime cost and risk.
- Implications: Every ABB in Phase E records the reuse, buy, build decision. Custom builds need an ADR.

## PRN-02 Cloud first, managed services preferred

- Statement: Host on the client's chosen cloud and prefer managed platform services over self managed infrastructure.
- Rationale: A small team cannot run undifferentiated infrastructure well.
- Implications: Self managed compute, databases, or Kubernetes need an ADR with operating cost.

## PRN-03 API first

- Statement: Every interface is a versioned contract defined before implementation.
- Rationale: Contracts decouple teams and vendors and make change safe.
- Implications: OpenAPI or AsyncAPI in `contracts/` before code. Contract changes go through `/adm:change`.

## PRN-04 Event driven integration where state changes cross boundaries

- Statement: Systems publish business events rather than poll each other.
- Rationale: Loose coupling, resilience, and auditability.
- Implications: Idempotent consumers, dead letter handling, and a published event catalog.

## PRN-05 Data is an asset with an owner

- Statement: Every data entity has an owner, a classification, and a retention rule.
- Rationale: Trusted data is the foundation for analytics and AI.
- Implications: Phase C records ownership and classification. PII is minimized and protected.

## PRN-06 Secure by design

- Statement: Identity, least privilege, and secrets management are designed in Phase D, not added later.
- Rationale: Retrofitting security costs more and leaves gaps.
- Implications: Managed identities or roles, secrets from vault, security review before each phase review that touches design or code.

## PRN-07 Everything as code

- Statement: Infrastructure, pipelines, and policy are versioned code.
- Rationale: Repeatable environments, reviewable change, fast recovery.
- Implications: No manual changes to environments. Drift is a defect.

## PRN-08 Governance proportional to risk

- Statement: Governance is lightweight, outcome focused, and scaled to the risk of the change.
- Rationale: Governance that slows delivery without reducing risk gets bypassed.
- Implications: Tailored ADM, short deliverables, and change classification in Phase H.

## PRN-09 Enforced, not assumed

- Statement: A rule a tool can check is checked by a tool on every push, not kept by memory or by instructions alone.
- Rationale: Instructions guide the next session. Tools guard every contributor, including the ones who never read the instructions.
- Implications: Each CLAUDE.md rule or code review guardrail that a lint rule, test, CI step, or hook could hold gets a story to add that check. Boundary rules between layers and building blocks are lint rules with fixture tests that prove they fire. A test run that finds no tests fails. `/adm:architecture-check` lists rules still kept only by convention.

## PRN-10 Humans decide

- Statement: The architect, or the client approver named in tailored-adm.md, makes every architecture, approval, and release decision. Claude drafts, recommends, and checks.
- Rationale: Accountability for a decision stays with a person who can be asked about it.
- Implications: Claude never sets an approval, review, contract, or compliance decision without the architect's explicit answer in the conversation. Claude never writes a TOGAF definition in the glossary. Accepted ADRs change only through a new ADR the architect accepts. Every task waits for approval before commit.

## Self assessment

Fill this in at `/adm:gate P` and again at `/adm:gate G`. One line per principle: how well the project honors it today, the evidence, and the weakest spot. Be honest. A principle the project cannot honor is a candidate for an ADR or for removal.

| Principle | Honored today | Evidence | Weakest spot |
| --- | --- | --- | --- |
| PRN-01 | TODO | | |
