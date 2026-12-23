# Sprint 01 validation evidence (2026-12-23 JST)

| Check | Actual result |
| --- | --- |
| Repository checker | Passed: 88 cases, 115 mapped skills, dependency graph/scaffold |
| Independent Python reference check | Passed: expected six IPv4 /24s and 1,506 usable addresses; text-level resource and rule structure |
| Diagram rendering | Graphviz generated original editable DOT, SVG and PNG for Level 1 |
| Terraform CLI availability | Not installed in authoring environment |
| Terraform fmt / init / validate | Not executed |
| Terraform mock tests | Prepared, not executed |
| Provider lock file | Not generated; exact documented example version selected |
| GitLab CI | YAML structure parsed locally; no runner execution |
| Live AWS | No API calls or resource activity |
| Security scan | No full IaC scanner or independent code review executed |
| User mastery | Not assessed |

The independent Python checker tests the documented design and selected text patterns only. It does not parse or validate HCL, verify provider behavior or prove connectivity. Before any future live planning, run the toolchain in an isolated credential-free environment, record tool/provider versions and test output, create and review the dependency lock, perform security/policy scans and review actual account, CIDR, quotas, Region, pricing, identity and authorization. No deployment approval exists.
