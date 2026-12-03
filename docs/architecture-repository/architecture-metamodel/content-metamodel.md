# Tailored content metamodel

A minimal subset of the TOGAF content framework, enough to trace a business driver to a running test.

```mermaid
flowchart LR
  driver[Driver and Goal] --> req[Requirement]
  principle[Principle] --> req
  req --> abb[Architecture Building Block]
  abb --> sbb[Solution Building Block]
  gap[Gap] --> wp[Work Package]
  sbb --> wp
  wp --> story[Story]
  feature[Feature] --> story
  story --> test[Test]
  req --> test
```

## ID conventions

| Element | Prefix | Example | Home |
| --- | --- | --- | --- |
| Driver or goal | `DRV` | DRV-01 | Architecture Vision |
| Principle | `PRN` | PRN-03 | Architecture Principles |
| Requirement | `REQ` | REQ-012 | Requirements register |
| Constraint | `CON` | CON-02 | Requirements register |
| Gap | `GAP` | GAP-B-04 (domain letter B, C-DATA, C-APP, D) | Architecture Definition Document |
| ABB | `ABB` | ABB-07 | Building block catalog |
| SBB | `SBB` | SBB-07a | Building block catalog |
| Transition Architecture | `TA` | TA-1 | Architecture Roadmap |
| Work package | `WP` | WP-03 | Implementation and Migration Plan |
| Feature | `FEAT` | FEAT-02 | Features table in the Implementation and Migration Plan, doc in `docs/features/` |
| Story and task | `STORY`, `TASK` | STORY-03.2, TASK-03.2.1 | Implementation and Migration Plan |
| Decision | `ADR` | ADR-0004 | Decision log |
| Change request | `CR` | CR-005 | Change requests |
| Permission | `PRM` | PRM-03 | Permissions register |
| Code review finding | `R<n>-<nn>` | R2-04 | `docs/code-review/` reports |
