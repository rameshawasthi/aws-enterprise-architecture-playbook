# D1-031 — Database high availability and read scaling

**Status:** Planned | **Difficulty:** Advanced | **Priority:** P2
**Fictional sector:** Banking; not a real customer deployment.

## Proposed business objective
Maintain transaction service through AZ failures and isolate read traffic.

- SAP-C03 skills: 1.5.4
- Candidate technologies: RDS Multi-AZ, Aurora replicas, RDS Proxy, DynamoDB global tables
- Terraform focus: provider aliases, lifecycle protection, subnet groups
- Prerequisites: D1-030
- Implementation: Level 1 first; Level 2 candidate: Design only initially; Level 3 production reference only.
- Deployment approval: Not granted.

Expand using [case study template](../../../templates/CASE-STUDY.md) after approval. Verify features, costs, quotas, alternatives and provider support during design. No implementation evidence yet.
