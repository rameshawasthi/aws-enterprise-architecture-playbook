# D5-009 — Centralized multi-account operational log routing

**Status:** Planned | **Difficulty:** Advanced | **Priority:** P2
**Fictional sector:** Enterprise IT; not a real customer deployment.

## Proposed business objective
Archive workload logs centrally while separating operational access from security audit trails.

- SAP-C03 skills: 5.3.3
- Candidate technologies: CloudWatch Logs subscriptions, Firehose, S3, KMS
- Terraform focus: cross-account policies, destinations, retention
- Prerequisites: D2-008,D5-007
- Implementation: Level 1 first; Level 2 candidate: Design only initially; Level 3 production reference only.
- Deployment approval: Not granted.

Expand using [case study template](../../../templates/CASE-STUDY.md) after approval. Verify features, costs, quotas, alternatives and provider support during design. No implementation evidence yet.
