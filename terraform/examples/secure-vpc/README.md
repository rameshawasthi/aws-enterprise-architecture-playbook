# D1-001 offline example root

**Level 1 only.** This configuration can create AWS networking if used with real credentials; do not run a normal plan, apply, destroy, import or backend migration. No authorized target AWS account exists. All sample inputs, including TEST-NET-3 and account IDs in tests, are illustrative.

Prerequisites: reviewed Terraform CLI 1.7+ (<2.0), network or internal registry mirror for the selected AWS provider 6.74.0, no cloud credentials or metadata access in the test environment. Version 6.74.0 is a selected documented release for reproducibility, not a claim of latest. Lock file must be generated and reviewed on first successful initialization; not fabricated or included in this package.

From the repository root, perform these local commands (no AWS connection; registry access may be needed):

```sh
terraform fmt -check -recursive terraform
cd terraform/modules/vpc
terraform init -backend=false -input=false
terraform validate
terraform test
cd ../../examples/secure-vpc
terraform init -backend=false -input=false
terraform validate
terraform test
```

The module and example tests use mock providers and plan commands only. Keep AWS environment variables, credentials files and instance metadata inaccessible; use isolated execution. The module's first init may choose another 6.x release unless the tester explicitly uses the reviewed example lock version for module compatibility; review the resulting module test lock and report version. The example pins 6.74.0. Formatting, initialization, validation and mock tests have not run in the authoring environment because Terraform CLI is unavailable.

Expected: plan-only tests validate tier CIDRs, AZ distribution, automatic public IPv4 off, route association count and selected rule contracts, and reject invalid VPC CIDR, duplicate AZs and unrestricted supplier ranges. The pre-existing provider-free example in ../offline can be used for basic HCL practice. A separate production root with approved backend, real account allowlist and explicit authorization is required for any live plan. Never commit local state, plan artifacts or real input values.
