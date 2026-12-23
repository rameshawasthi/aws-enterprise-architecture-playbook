# D5-001 — Terraform foundations and safe remote state

**Part A prepared; full case remains in progress.** P0 / Foundation. Fictional enterprise shared platform. SAP-C03 5.1.1 and 5.1.3; no mastery or live state evidence.

## Objective

Move inconsistent manual network configurations to version-controlled, reviewable infrastructure definitions and reusable modules. Terraform's HCL describes desired infrastructure, providers translate resource operations into APIs, and dependency references establish execution ordering. A plan previews differences against observed infrastructure and state; applying a plan is a separately authorized change.

| Concept | Application |
| --- | --- |
| Resource / data source | Manage an object / read existing data; no live data sources in L1 |
| Variable, local, output | Input, internally derived value, module return value |
| for_each / count | Stable map-keyed instances versus indexed homogeneous instances |
| Module | Small cohesive contract; root configures providers and environment |
| Version constraint / lock | Allowed versions versus selected provider and hashes |
| State / plan | Resource address-to-object mapping and cached attributes / proposed changes |
| Backend / lock | State storage and concurrency control |
| import / moved | Adopt existing resource / preserve address identity through refactor; separate approval |

## Comparison

Terraform supports AWS and other infrastructure through providers; it requires explicit state management. CloudFormation uses AWS-managed stacks and change sets; CDK generates CloudFormation from programming language constructs. StackSets is useful for standardized AWS multi-account/Region deployment. Terraform is selected for this portfolio's reusable multi-platform engineering approach, not because AWS-native alternatives are inferior.

## Exercises

Review [provider-free CIDR example](../../../terraform/examples/offline/main.tf); when a local Terraform CLI is available run fmt, init -backend=false, validate and a provider-free plan. Do not run a normal plan on the AWS example. Its mock tests require Terraform 1.7+ and provider schema installation.

## Part B design backlog

Use dedicated state root and environment-specific credentials. Versioned encrypted S3 with blocked public access; native S3 lockfile on a compatible Terraform release. DynamoDB locking is deprecated. Restrict state key and lockfile access with least privilege; protect backups and review recovery. No state, raw plan, secrets or keys in Git. Sensitive flags redact output, not stored state. Prefer workload runtime retrieval of Secrets Manager or SSM Parameter Store values using narrowly scoped roles rather than passing raw values through Terraform; investigate supported ephemeral/write-only features when necessary. Secret rotation, KMS, state migration, import, drift and operational evidence pending. No backend deployed or initialized.

Official references: [Provider requirements](https://developer.hashicorp.com/terraform/language/providers/requirements), [S3 backend](https://developer.hashicorp.com/terraform/language/backend/s3), [mock testing](https://developer.hashicorp.com/terraform/language/tests/mocking), [SAP-C03 Domain 5](https://docs.aws.amazon.com/aws-certification/latest/solutions-architect-professional-03/solutions-architect-professional-03-domain5.html).
