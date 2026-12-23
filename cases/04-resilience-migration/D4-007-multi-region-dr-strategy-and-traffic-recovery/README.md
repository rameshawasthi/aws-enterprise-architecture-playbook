# D4-007 — Multi-Region DR strategy and traffic recovery

**Status:** Planned | **Difficulty:** Advanced | **Priority:** P2
**Fictional sector:** Banking; not a real customer deployment.

## Proposed business objective
Select backup/restore, pilot light, warm standby or active-active from RTO and RPO.

- SAP-C03 skills: 4.2.1,4.2.4
- Candidate technologies: Route 53, ARC, Global Accelerator, S3 CRR, Aurora Global Database, DynamoDB global tables
- Terraform focus: region aliases, separate state, failover plan
- Prerequisites: D1-008,D1-031
- Implementation: Level 1 first; Level 2 candidate: Design only; Level 3 production reference only.
- Deployment approval: Not granted.

Expand using [case study template](../../../templates/CASE-STUDY.md) after approval. Verify features, costs, quotas, alternatives and provider support during design. No implementation evidence yet.
