# Architecture Contract

> Phase G. Drafted by `/adm:contract`. The agreement between the design authority (the architect) and the implementation work, with the sponsor or client approver as a signatory for client work.

## 1. Parties

- Design authority: TODO
- Implementation: architect with Claude Code
- Client approver: TODO

## 2. Architecture baseline governing this contract

- Architecture Definition Document version: TODO (git commit)
- Architecture Requirements Specification version: TODO
- Implementation and Migration Plan version: TODO
- Accepted ADRs: TODO

## 3. Work packages in scope

| WP | Transition Architecture | Target compliance level |
| --- | --- | --- |

## 4. Conformance requirements

- Implementation follows the principles, standards in the Standards Information Base, and contracts in `contracts/`
- Every story meets its story and task level AC with evidence
- Non functional requirements verified as stated in the ARS
- Security reviewer high findings closed before a work package closes

## 5. Compliance review process

`/adm:compliance <WP>` before each work package closes. Levels as defined in phase-review-criteria.md. A work package closes at Conformant or Fully conformant. Anything lower stays open until fixed, rescoped through `/adm:change`, or covered by a dispensation.

## 6. Dispensations

Granted only by the architecture board, time bound, recorded here and in adm-status.md.

| ID | WP | Deviation | Reason | Expires |
| --- | --- | --- | --- | --- |

## 7. Change

Any change to the governing architecture after signature goes through `/adm:change`.

## 8. Signatures

- Design authority: TODO  date: TODO
- Client approver: TODO  date: TODO
