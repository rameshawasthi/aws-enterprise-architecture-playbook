# AWS Enterprise Architecture & Engineering Playbook

An independent engineering portfolio of original, fictional enterprise scenarios. The playbook integrates architectural reasoning, Terraform, GitHub-based CI/CD, security, resilience, operations and cost optimization. Not an exam answer bank or a representation of employer deployments.

## Phase 0 baseline
- 84 core cases and 4 optional enterprise extensions.
- 21 official SAP-C03 tasks and 115 skills mapped, not yet implemented or mastered.
- First project: D1-001 Secure Segmented VPC Foundation (Level 1 code prepared; Terraform validation and learner review pending).
- Prepared for the owner-approved private GitHub repository: [rameshawasthi/aws-enterprise-architecture-playbook](https://github.com/rameshawasthi/aws-enterprise-architecture-playbook). No AWS resource changes or cloud credentials.

## Current sprint
- [Foundation Sprint 01](docs/sprints/FOUNDATION-SPRINT-01.md)

## Navigation
- [Roadmap](ROADMAP.md) and [CSV](ROADMAP.csv)
- [Domain coverage](DOMAIN-COVERAGE.md), [status](PROJECT-STATUS.md), [learning](LEARNING-PROGRESS.md)
- [Engineering standards](docs/ENGINEERING-STANDARDS.md)
- [Service catalog](AWS-SERVICE-CATALOG.md), [module catalog](terraform/MODULE-CATALOG.md)
- [Case template](templates/CASE-STUDY.md), [ADR](templates/ADR.md)
- [First-project proposal](docs/FIRST-PROJECT.md)
- [Security](SECURITY.md), [GitHub workflow](docs/GITHUB-WORKFLOW.md), [GitLab comparison](docs/GITLAB-WORKFLOW.md), [references](docs/REFERENCES.md)

## Work levels
1. Architecture, diagrams, offline code and static/mock tests; no cloud provisioning.
2. Time-limited, isolated, cost-reviewed lab (optional, explicitly approved).
3. Production-grade enterprise reference design with controls and estimated TCO; not a live deployment.

Run python3 scripts/check_repository.py from the extracted folder. Phase 0 approved for Level 1 only. Owner approved private GitHub repository creation and the initial Foundation Sprint 01 upload on 2026-12-23 (JST). Future pushes, merges, publication, and AWS operations require separate approval. Run python3 scripts/check_sprint01.py for independent reference checks. Credential-free structural checks are available locally. No GitHub Actions workflow, deployment, OIDC or remote state access is enabled by this initial upload.

No third-party training material, employer information, credentials or deployment claims included. Public release and license selection require owner approval.
