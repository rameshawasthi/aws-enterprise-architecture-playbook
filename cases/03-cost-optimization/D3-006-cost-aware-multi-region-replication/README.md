# D3-006 — Cost-aware multi-Region replication

**Status:** Planned | **Difficulty:** Advanced | **Priority:** P2
**Fictional sector:** Retail; not a real customer deployment.

## Proposed business objective
Replicate only critical data while meeting agreed recovery objectives.

- SAP-C03 skills: 3.2.3,3.4.4
- Candidate technologies: S3 CRR, DynamoDB global tables, Backup, lifecycle
- Terraform focus: provider aliases, replication rules, retention variables
- Prerequisites: D1-031,D4-007
- Implementation: Level 1 first; Level 2 candidate: Model only; Level 3 production reference only.
- Deployment approval: Not granted.

Expand using [case study template](../../../templates/CASE-STUDY.md) after approval. Verify features, costs, quotas, alternatives and provider support during design. No implementation evidence yet.
