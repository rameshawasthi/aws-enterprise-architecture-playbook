# GitHub repository and workflow

Primary private repository: https://github.com/rameshawasthi/aws-enterprise-architecture-playbook

Owner approved the initial private repository and Foundation Sprint 01 upload (2026-12-23 JST). AWS deployment, cloud credentials, real plans, remote state, workflow execution, merge and external publishing remain unapproved. The original GitLab pipeline is an inactive comparison artifact in this GitHub repository.

## Level 1 validation

Run locally, without AWS credentials:

```sh
python3 scripts/check_repository.py
python3 scripts/check_sprint01.py
```

These are structural and independent reference checks, not Terraform CLI or AWS tests. Terraform validation and mocked tests remain unexecuted until the reviewed toolchain is available.

## Future GitHub Actions / pull request workflow

1. Create a reviewed feature branch for each case.
2. Review the diff, secret scan, design, costs, architecture diagrams and evidence.
3. Add a credential-free validation-only Actions workflow after owner approval; pin action revisions and use read-only repository permissions.
4. Require reviewed pull requests before merging; review available repository protection settings separately.
5. Any cloud plan, deployment, state access, or OIDC federation requires a separate approved design and explicit authorization. Never allow credentials in untrusted PR jobs.

No GitHub Actions workflow is enabled in this initial upload.
