# D1-009 — Stateless resilient web tier

**Status:** Planned | **Difficulty:** Intermediate | **Priority:** P1
**Fictional sector:** Retail; not a real customer deployment.

## Proposed business objective
Replace host-local sessions with a scalable, replaceable application tier.

- SAP-C03 skills: 1.1.2,1.1.10
- Candidate technologies: EC2, ALB, ASG, launch templates, DynamoDB, ElastiCache, RDS
- Terraform focus: modules, launch template, user_data, lifecycle
- Prerequisites: D1-001
- Implementation: Level 1 first; Level 2 candidate: Optional small lab; Level 3 production reference only.
- Deployment approval: Not granted.

Expand using [case study template](../../../templates/CASE-STUDY.md) after approval. Verify features, costs, quotas, alternatives and provider support during design. No implementation evidence yet.
