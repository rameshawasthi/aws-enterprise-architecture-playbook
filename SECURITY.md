# Security policy

- Never commit credentials, tokens, secret variable files, state, backups, raw plans, private evidence, exam source or employer data.
- Prefer least privilege, MFA, short-lived STS sessions and GitHub Actions OIDC tokens scoped to approved issuer, audience, repository and subject/ref or environment claims; separate plan/read and deployment roles.
- Bound account and Region; production state isolated; deny public storage unless explicitly justified; encrypt and log; no unrestricted SSH/RDP.
- Untrusted forks/PRs must never receive cloud credentials or privileged runners. Protect branches and restrict deployment identities; review and pin tools.
- Treat artifacts and logs as sensitive; do not expose OIDC tokens or raw state/plan. Redact evidence.
- Before publication run secret and dependency scans. If credentials leak, revoke/rotate immediately and remediate history under incident procedures.
- Report issues privately to repository owner through an approved security contact (not yet configured). No secret-related public issues.
- No applies, destroy, org changes, paid resources, failover or publication without explicit approval.
