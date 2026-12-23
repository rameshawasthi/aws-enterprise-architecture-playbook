# Foundation Sprint 01 — Terraform, IAM and secure networking

Date: 2026-12-23 (JST). Phase 0 design review approved. Implementation level: offline only. Original sprint prepared offline; subsequently approved for the initial private GitHub repository upload. AWS resources remain unmodified.

## Sequence and scope

1. D5-001 Part A: declarative HCL, providers, dependency graph, inputs/locals/outputs, state concept, versioning and module reuse. Full state bootstrap, drift and secret integration remain in Part B.
2. D2-003 Part A: authentication vs authorization, IAM roles, policy evaluation, temporary credentials and separation of human/CI identities. No roles or identity providers created.
3. D1-001: original fictional supplier-portal VPC design, reusable module, mock tests, risk controls and ADRs.
4. Gate: learner can explain the architecture and complete review; Terraform toolchain tests and independent code review pending. A Level 2 lab requires separate written approval, not implied by Level 1.

## Dependency graph

Terraform basics + IAM essentials → VPC module design → reviewed network contract → D2-001 organization/landing zone, D3-007 tagging and budgets, D5-001 Part B secure state, D5-002 CI/OIDC. This learning order supplements, rather than changes, the Phase 0 case dependency graph.

Official objectives: D1-001 1.4.2 primary; 1.4.3 introduced. D2-003 2.1.3/2.1.5 introduced. D5-001 5.1.1 introduced; 5.1.3 secure application secrets discussed, not completed. Cost, reliability and observability are supporting design considerations rather than completed skills.

## Commands and control boundary

Local file editing, Python structural verification, provider-free exercises and mocked plan-only tests are permitted. Provider registry access is distinct from AWS access. No normal AWS plan, state bootstrap, role assumption, cloud credentials, AWS resource changes authorized. The initial GitHub repository upload is separately approved. CI workflow execution and cloud jobs remain disabled.

## Deliverables

- [Terraform primer](../../cases/05-operational-excellence/D5-001-terraform-foundations-and-safe-remote-state/README.md)
- [IAM primer](../../cases/02-security-governance/D2-003-cross-account-iam-and-workload-identities/README.md)
- [Secure VPC case](../../cases/01-cloud-architecture/D1-001-secure-segmented-vpc-foundation/README.md)
- [Module](../../terraform/modules/vpc/README.md), [example](../../terraform/examples/secure-vpc/README.md)
- [Validation evidence](SPRINT-01-VALIDATION.md)

## Review questions

1. What is the difference between configuration, state and plan?
2. Why does a role require a trust policy and a permissions policy?
3. Why is a subnet with an IGW route not necessarily internet-reachable?
4. Why do application and data subnets still have a local route?
5. What changes are needed for controlled outbound internet access, and what new risks and costs appear?
6. Why is a two-AZ network not evidence of application HA?
