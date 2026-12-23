# D2-005 — Key management and encryption at rest

**Status:** Planned | **Difficulty:** Intermediate | **Priority:** P1
**Fictional sector:** Banking; not a real customer deployment.

## Proposed business objective
Separate key administration from data access and test recovery across accounts.

- SAP-C03 skills: 2.2.1,2.4.1
- Candidate technologies: KMS, S3 SSE-KMS, EBS, RDS, grants
- Terraform focus: kms modules, policy documents, key aliases, lifecycle
- Prerequisites: D2-003
- Implementation: Level 1 first; Level 2 candidate: Optional small lab; Level 3 production reference only.
- Deployment approval: Not granted.

Expand using [case study template](../../../templates/CASE-STUDY.md) after approval. Verify features, costs, quotas, alternatives and provider support during design. No implementation evidence yet.
