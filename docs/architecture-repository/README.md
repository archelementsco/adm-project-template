# Architecture Repository

Structured after the TOGAF 10 Architecture Repository. Everything here is markdown so it diffs and reviews in git.

| Folder | TOGAF component | What lives here |
| --- | --- | --- |
| `architecture-metamodel/` | Architecture Metamodel | The tailored content metamodel, ID conventions, and the glossary the architect writes |
| `architecture-capability/` | Architecture Capability | Tailored ADM, Architecture Principles, governance and phase review criteria |
| `architecture-landscape/` | Architecture Landscape | Architecture Vision, Architecture Definition Document, Architecture Roadmap, Implementation and Migration Plan |
| `standards-information-base/` | Standards Information Base | Cloud adapters, engineering standards, client mandated standards |
| `reference-library/` | Reference Library | Templates: ADR, change request, compliance assessment, building block |
| `governance-log/` | Governance Log | Request for Architecture Work, Statement of Architecture Work, Architecture Contract, ADRs, phase reviews, compliance assessments, architecture checks, change requests, ADM status |
| `architecture-requirements-repository/` | Architecture Requirements Repository | Requirements register and Architecture Requirements Specification |
| `solutions-landscape/` | Solutions Landscape | Building block catalog (ABBs and SBBs), deployed solution inventory, permissions register |

API contracts live at the repo root in `contracts/` so engineering tooling finds them. The Architecture Requirements Specification references them. Code review reports and fix prompts live in `docs/code-review/`, the machine setup guide in `docs/setup.md`, and one doc per feature explaining how the code achieves it in `docs/features/`.

TOGAF is a registered trademark of The Open Group, used here only as a descriptive reference. No text from the TOGAF Standard is reproduced in this repo.
