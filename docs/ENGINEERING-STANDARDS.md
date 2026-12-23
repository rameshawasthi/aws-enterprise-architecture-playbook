# Architecture and engineering standards

## Architecture diagrams
Use original Mermaid or Draw.io source, export SVG/PNG when render tools are available. Use current AWS architecture icons where useful (check usage terms). Never reuse training diagrams. Show account, Region, AZ, VPC, subnet and trust boundaries; route/traffic direction, protocols where material, DNS, application/data/identity/control/failure/deployment flows. Differentiate proposed/existing, lab/production; verify diagrams against Terraform and runbooks.

## Naming and tags
- Stable case IDs, primary domain + supporting skills. Do not renumber.
- Resource pattern where allowed: aep-{env}-{workload}-{component}-{region-short}; lower-case, service-specific limits, unique non-sensitive suffix for global names. Region codes consistent.
- Required tags: Project, Environment, Owner, CostCenter, ManagedBy=Terraform, CaseID, DataClassification, Expiry (lab). No personal/employer data.
- Branch feature/D1-001-secure-vpc; descriptive commit docs(D1-001): add architecture decision. Review PR against criteria.

## Terraform
- Module structure: main.tf, variables.tf, outputs.tf, versions.tf, README, tests, examples; types, descriptions, validation, deterministic names and cohesive contracts.
- Roots select compatible released Terraform and AWS Provider versions after registry verification. Commit provider lock file; pin module versions independently. Review upgrades. Pin CI images by digest before remote run.
- Provider aliases for accounts/Regions, allowed_account_ids guard, explicit Region/account checks and role separation. No static access keys.
- Use for_each for stable named identities, count for homogeneous resources, locals, functions, data sources, dependency graph; depends_on only when references don't express dependencies. Use moved/import blocks and migration plans instead of arbitrary state surgery.
- Separate state and IAM role by environment/account; secure S3 state bucket with versioning, public-access block, encryption, constrained key-level permissions and native S3 state locking (use_lockfile=true on compatible Terraform). DynamoDB locking is deprecated; existing use requires planned migration. Bootstrap independently with approved state transfer.
- Sensitive output marking is redaction, not secret removal. State/plan can contain secrets. Prefer secret references and provider-supported ephemeral/write-only features; no state or raw plan in Git/public artifacts.
- fmt -check, init -backend=false, validate, policy and mock tests before real planning. Validate does not verify remote API behavior. Use plan -refresh-only to review drift; deprecated refresh avoided. Live plan can access state and provider APIs: require approval and scoped credentials.
- CLI workspaces are not separate security boundaries. Use separate roots and credentials; evaluate HCP Terraform only with licensing/run mode reviewed. No auto-approve for labs.

## GitHub CI/CD and security
GitHub is primary. The initial upload includes local structural checks only; no Actions workflow enabled. Later stages: style, backend-disabled init, validate, mock tests, security scans, policy, explicitly approved plan, PR review, separately approved deployment, post-deploy checks, drift and cleanup. Plan artifacts remain confidential. Protect main; no privileged runner or cloud credentials for untrusted PRs; pin actions/tools. Evaluate GitHub OIDC trust for the specific repository, ref or environment and audience; separate read and deploy roles and verify target account/Region. Evaluate available repository-plan controls; keep deployment disabled until equivalent independent documented approvals exist.

## Testing and validation
Static: fmt, schema, lint, dependency/secret scan, mocks, policy; functional: expected configuration; connectivity: route/DNS/TLS/positive and negative flows; performance: workload metrics/quotas; failure: approved nonprod experiments; security: negative access; operational: alarm/runbook; recovery: RTO/RPO measured, not assumed. Record test ID, date, environment, expected/observed, evidence, reviewer and rollback. Redact all sensitive output. No destructive tests without explicit approval.

## Cost engineering
Estimate both small lab and production reference via AWS Pricing Calculator/service price pages: date, Region, usage, currency, fixed/variable, hourly/one-time, network/transfer/storage/requests/backup/logging/KMS, idle and tax exclusions. Compare 730-hour production example with bounded lab hours. Never assume free tier. Budgets alert, not instantaneous hard limits. Set cost ceiling and expiry, check billing lag, cleanup retained snapshots/logs/ENIs/IPs/buckets. Do not purchase commitments without approval.

## Implementation levels
- L1: architecture + offline code/tests; no cloud APIs/remote state/credentials.
- L2: isolated temporary lab, explicit account/Region/budget/start/end/change plan/cleanup approval. Avoid NAT/TGW/Firewall/Direct Connect/EKS/Private CA/CloudHSM and multi-Region paid managed designs by default; add only when separately justified.
- L3: realistic enterprise reference, six pillars, threat model, quotas, security, HA/DR, RTO/RPO and operations; not deployed.
- Approval required for remote creation, external publication, merging/pushing, provisioning, modifications and destruction. Plan tied to reviewed commit and environment; replan after change. Track expected vs observed.
