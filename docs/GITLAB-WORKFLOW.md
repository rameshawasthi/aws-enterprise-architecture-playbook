# GitLab workflow — historical comparison, not executed

GitHub is the primary repository as approved on 2026-12-23. This document and .gitlab-ci.yml are retained only as the original GitLab alternative. Do not create a GitLab remote or execute these steps without separate approval.

GitLab namespace, tier, runner and license are not yet confirmed. Starter job is credential-free, validation-only. Review and pin runner image digest before remote CI execution.

Once separately approved, create an empty PRIVATE GitLab project named aws-enterprise-architecture-playbook. Exclude private source audit and PDFs. From the extracted repository (not its parent):

    python3 scripts/check_repository.py
    git init -b main
    git status --short
    git add .
    git diff --cached --stat
    git diff --cached --check
    git commit -m "chore: initialize architecture engineering playbook"
    git remote add origin https://gitlab.com/<approved-namespace>/aws-enterprise-architecture-playbook.git
    git push -u origin main
    git switch -c feature/D1-001-secure-vpc-foundation

The URL is a placeholder. No commands for remote creation/push have been executed. If a remote already contains content, review it first and reconcile histories without force-push. Configure protected main, MR review and CI checks. Public visibility requires separate approval.

| Stage | Access | Gate |
|---|---|---|
| Repository validation | None | Phase 0 metadata and dependency check |
| fmt/init -backend=false/validate | No AWS credential | Pinned provider/module dependencies |
| Mock test/security/policy | No AWS credential | Approved scan tools, reports, fail closed |
| Plan | Dedicated read-scoped AWS OIDC role | Protected plan, exact commit/environment; explicit approval to access state |
| Review | Authorized reviewers | MR plus independent change approval |
| Deploy | Temporary deployment role | Disabled until separately approved; serialize per state |
| Post-deploy | Scoped read/test role | Observed evidence and rollback criteria |
| Drift | Scoped read-only role | Notify, no auto-apply |
| Cleanup | Separate approved teardown role | Reviewed destroy plan and residual bill check |

Premium/Ultimate protected environment approvals are not assumed. For lower tier use independent external approval controls or keep deploy disabled. No tokens or raw state/plan in CI output.
