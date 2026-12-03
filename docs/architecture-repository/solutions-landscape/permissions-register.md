# Permissions register

Every permission the solution asks for gets a row and a reason here before it ships: API scopes, OAuth consents, cloud role assignments, managed identity grants, app manifest scopes and modules, data stores, and pipeline credentials. A permission with no row is a finding for `/adm:architecture-check`, `/adm:code-review`, and the `security-reviewer` subagent.

Update this file in the same change that adds, widens, or removes a permission. `/adm:infra` and `/adm:build` do this as part of the story.

| ID | Permission or resource | Granted to | Scope | Why it is needed | Narrower option considered | REQ or ADR | Added |
| --- | --- | --- | --- | --- | --- | --- | --- |
| PRM-01 | TODO | | | | | | |

## Data stores

One row per store or storage entity the solution writes to.

| Store or entity | Data held | Classification | Retention | Who can read | Why it is needed |
| --- | --- | --- | --- | --- | --- |

## Removed permissions

| ID | Removed on | Reason |
| --- | --- | --- |
