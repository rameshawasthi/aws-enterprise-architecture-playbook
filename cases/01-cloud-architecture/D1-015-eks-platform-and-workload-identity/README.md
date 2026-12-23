# D1-015 — EKS platform and workload identity

**Status:** Planned | **Difficulty:** Advanced | **Priority:** P2
**Fictional sector:** Manufacturing; not a real customer deployment.

## Proposed business objective
Establish a shared Kubernetes platform with safe workload isolation and autoscaling.

- SAP-C03 skills: 1.1.6,1.1.9,1.1.10,2.1.2
- Candidate technologies: EKS, ECR, Pod Identity, IRSA, AWS Load Balancer Controller, HPA, Karpenter
- Terraform focus: providers, kubernetes/helm integration, dependencies, environment roots
- Prerequisites: D1-001,D2-003,D5-004
- Implementation: Level 1 first; Level 2 candidate: Design only initially; Level 3 production reference only.
- Deployment approval: Not granted.

Expand using [case study template](../../../templates/CASE-STUDY.md) after approval. Verify features, costs, quotas, alternatives and provider support during design. No implementation evidence yet.
