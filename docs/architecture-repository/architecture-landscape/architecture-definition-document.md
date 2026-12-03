# Architecture Definition Document

> Phases B, C, D. Drafted by `/adm:define`. Requirements live in the Architecture Requirements Specification, not here. Diagrams in Mermaid.

## 1. Scope and principles applied

TODO. Reference the SoAW scope and the principles that most shape this design.

## 2. Business Architecture (Phase B)

### Baseline

TODO. Capabilities, value streams, actors, and processes the solution touches today.

### Target

TODO

### Gap analysis

| Gap | Baseline | Target | Resolution (new, changed, retired) |
| --- | --- | --- | --- |
| GAP-B-01 | | | |

## 3. Data Architecture (Phase C)

### Baseline and target logical model

```mermaid
erDiagram
  ENTITY_A ||--o{ ENTITY_B : has
```

| Entity | Owner | Classification | Retention | System of record |
| --- | --- | --- | --- | --- |

### Gap analysis

| Gap | Baseline | Target | Resolution |
| --- | --- | --- | --- |
| GAP-C-DATA-01 | | | |

## 4. Application Architecture (Phase C)

### Target application view

```mermaid
flowchart TB
  app1[Application] -->|REST| app2[Application]
```

| Application or component | Responsibility | Interfaces | Contract |
| --- | --- | --- | --- |

### Gap analysis

| Gap | Baseline | Target | Resolution |
| --- | --- | --- | --- |
| GAP-C-APP-01 | | | |

## 5. Technology Architecture (Phase D)

### Target platform view

```mermaid
flowchart TB
  subgraph cloud[Cloud account or subscription]
    compute[Compute]
    data[(Data store)]
  end
```

| Component | Service | Environment | Scaling | Monthly estimate |
| --- | --- | --- | --- | --- |

### Security view

- Identity and access: TODO
- Secrets: TODO
- Network boundary: TODO
- Data protection: TODO

### Operability view

- Logging, metrics, tracing, alerts: TODO
- Backup and restore: TODO

### Gap analysis

| Gap | Baseline | Target | Resolution |
| --- | --- | --- | --- |
| GAP-D-01 | | | |

## 6. Cross domain impacts

TODO. Where a change in one domain forces change in another.

## 7. Decisions

Link each ADR in `governance-log/decision-log/`.
