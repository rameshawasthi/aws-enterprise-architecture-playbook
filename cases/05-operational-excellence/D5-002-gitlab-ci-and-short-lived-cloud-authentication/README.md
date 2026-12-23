# D5-002 — GitHub Actions CI and short-lived cloud authentication

**Status:** Planned | **Difficulty:** Intermediate | **Priority:** P0
**Fictional sector:** Enterprise IT; not a real customer deployment.

## Proposed business objective
Design a reviewable pipeline that validates infrastructure and uses temporary identities only after approval.

- SAP-C03 skills: 5.2.1,5.2.2
- Candidate technologies: GitHub Actions, IAM OIDC, STS, CodeBuild/CodePipeline/CodeCommit comparison, ECR Inspector
- Terraform focus: CI validation, provider lock, scan, plan, review
- Prerequisites: D5-001,D2-003
- Implementation: Level 1 first; Level 2 candidate: Offline first; Level 3 production reference only.
- Deployment approval: Not granted.

Expand using [case study template](../../../templates/CASE-STUDY.md) after approval. Verify features, costs, quotas, alternatives and provider support during design. No implementation evidence yet.
