# D4-009 — Central backup governance and immutable recovery

**Status:** Planned | **Difficulty:** Advanced | **Priority:** P1
**Fictional sector:** Energy; not a real customer deployment.

## Proposed business objective
Protect critical workloads from deletion or ransomware and demonstrate isolated restore.

- SAP-C03 skills: 4.3.1,4.3.4
- Candidate technologies: AWS Backup, Vault Lock, S3 Object Lock, EBS snapshot lock, KMS
- Terraform focus: backup plans, resource tags, lifecycle protections
- Prerequisites: D2-005,D2-001
- Implementation: Level 1 first; Level 2 candidate: Design only initially; Level 3 production reference only.
- Deployment approval: Not granted.

Expand using [case study template](../../../templates/CASE-STUDY.md) after approval. Verify features, costs, quotas, alternatives and provider support during design. No implementation evidence yet.
