# Engineering standards

## Default stack

- Node.js with TypeScript in strict mode
- Azure, preferring PaaS and serverless: Azure Functions, App Service, Azure SQL, Key Vault, Managed Identity
- GitHub and GitHub Actions
- Cloud first, API first, event driven where events fit. REST by default
- Secrets in Azure Key Vault or GitHub Actions secrets

Anything else is off stack. Name it as off stack and explain the tradeoff in an ADR before using it.

## Practices


- One work package story per branch, `story/<STORY-ID>-<slug>`. One PR per story.
- Tests first from acceptance criteria. Test names reference AC IDs.
- Lint, type check, unit, integration, SCA, and SAST run in the pipeline on every PR.
- Contracts versioned in `contracts/`. Breaking changes need a new version and a change request.
- Logs are structured JSON with a correlation ID. No PII or tokens in logs.
- Config through environment variables, secrets through vault references.
- Synthetic data only in tests and fixtures.
- Every new dependency is named and justified in the plan or PR: why, what it replaces, license, and maintenance state.
- Look up platform APIs, scopes, and limits in the platform's current documentation, through its MCP server where one exists. `docs/setup.md` lists them.
- Layer and building block boundaries are enforced by lint rules (for example ESLint import restrictions), with fixture tests that prove each rule fires.
- The test command fails when it finds no tests.
- CI runs a dependency audit on every pull request and fails on high findings. Workflow files are linted (actionlint for GitHub Actions).
- Every permission and data store has a row in `solutions-landscape/permissions-register.md`.

## Client mandated standards

Add the client's own standards here during the Preliminary Phase. They take precedence over everything above.
