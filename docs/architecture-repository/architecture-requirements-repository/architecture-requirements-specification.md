# Architecture Requirements Specification

> Phases B, C, D. Drafted by `/adm:define`. The quantitative companion to the Architecture Definition Document. Every row needs a number and a way to verify it.

## 1. Success measures

| KPI | Target | Measured by |
| --- | --- | --- |

## 2. Non functional requirements

| ID | Category | Requirement | Target | How verified |
| --- | --- | --- | --- | --- |
| REQ-NFR-01 | Availability | Monthly uptime | 99.9% | Synthetic probe and alert |
| REQ-NFR-02 | Performance | API p95 latency | < 300 ms at 50 rps | Load test in pipeline |
| REQ-NFR-03 | Security | Secrets retrieved from vault | 100% | IaC policy and scan |
| REQ-NFR-04 | Recoverability | RPO and RTO | 15 min and 4 h | Restore drill |
| REQ-NFR-05 | Cost | Prod monthly run cost | < TODO | Budget alert |

## 3. Interoperability requirements

| ID | Interface | Style | Contract | Auth | Failure handling |
| --- | --- | --- | --- | --- | --- |
| REQ-INT-01 | TODO | REST or event | `contracts/...` | OIDC, M2M, or key | retry, dead letter, idempotency key |

## 4. Constraints and assumptions

Pulled from the requirements register, types CON and ASM.

## 5. Implementation guidelines and specifications

TODO. Patterns and rules the implementation must follow beyond the Standards Information Base.

## 6. Money, autonomy, and safety

Required before any code when the project moves money, trades, or runs unattended. Each one is enforced in code and has a test.

| ID | Requirement | Target | How verified |
| --- | --- | --- | --- |
| REQ-SAFE-01 | Hard limits on amount, frequency, and allowed instruments | TODO | Unit tests at and past each limit |
| REQ-SAFE-02 | Kill switch the architect can trigger without a deploy | TODO (for example an App Configuration flag) | Test that flips it and confirms no action runs |
| REQ-SAFE-03 | Every action logged with enough detail to reconstruct it | TODO | Replay test from logs |
| REQ-SAFE-04 | Paper or sandbox mode runs before live | TODO (minimum duration or trade count) | Release record shows the paper run |
| REQ-SAFE-05 | Credentials only in Key Vault or Actions secrets, narrowest scope | TODO | IaC review and secret scan |
