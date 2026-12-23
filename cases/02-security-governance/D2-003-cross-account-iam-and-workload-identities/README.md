# D2-003 — Cross-account IAM and workload identities

**Part A design prepared; full case remains in progress.** P0 / Intermediate. Fictional platform team. SAP-C03 2.1.3 and 2.1.5 introduced.

## Business objective

Separate administrative, workload and pipeline identities. Engineers need federated access; workloads need only the actions their task requires; reviewed pipelines eventually need limited temporary credentials without static access keys.

## Model

Authentication identifies the caller. Authorization evaluates the requested action, resource and conditions. IAM Identity Center or federation provides human access; STS issues short-lived role credentials. A role trust policy specifies its allowed assumers; its permissions policies govern subsequent AWS actions. For cross-account assumption both the source identity permission and the target role trust must allow it. Explicit Deny prevails; SCPs, boundaries and session policies can constrain access and do not independently grant permission. Resource-policy evaluation has principal-specific nuances; do not treat a simple intersection diagram as complete evaluation logic.

```mermaid
flowchart LR
  H[Engineer] --> I[Identity Center / IdP]
  I --> S[STS role session]
  G[Future approved GitHub Actions workflow] -. ID token .-> O[Future IAM OIDC provider]
  O -. AssumeRoleWithWebIdentity .-> S
  T[Role trust policy] --> S
  S --> P[Role permissions + applicable guardrails]
  P --> R[Allowed AWS actions]
```

## Original illustrative design

| Actor | Identity | Permission intent |
| --- | --- | --- |
| Read-only network reviewer | Federated role | Describe approved network components |
| Deployment engineer | Separate approved role | Scoped network mutations; approval and target-account guard |
| GitHub Actions runner | Future OIDC federation | Distinct review/plan/deployment roles; project and ref restricted |
| Application workload | AWS service role | Access only its own data and secrets |

The Level 1 code creates none of these roles. For the future GitHub Actions case, review OIDC issuer, audience, repository, ref and environment subject conditions; restrict trust to an approved deployment context. No token or AWS role is configured at Level 1. Use separate credentials and roles per environment, and CloudTrail with Access Analyzer review. No broad administrative policy, permanent access keys, root usage or unapproved role delegation.

A teaching example (not a policy to deploy): verifier role can request ec2:DescribeVpcs in an approved region. DescribeVpcs requires Resource "*" rather than a fabricated VPC resource ARN; restrict by supported conditions and account role boundary. It must not have ec2:CreateVpc or iam:PassRole. Validate exact actions and supported resource conditions before future policy creation.

## Review gates

Confirm who assumes the role, which actions are granted, what limits exist, session expiry, logging and negative access tests. No runtime role tests attempted.

Official references: [AWS identity planning](https://docs.aws.amazon.com/IAM/latest/UserGuide/gs-identities.html), [cross-account policy evaluation](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic-cross-account.html), [GitLab OIDC for AWS](https://docs.gitlab.com/ci/cloud_services/aws/).
