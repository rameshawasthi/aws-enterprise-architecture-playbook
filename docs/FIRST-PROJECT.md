# D1-001 — Secure segmented VPC foundation
**Phase 0 proposal retained for context.** See the current [Sprint 01 case](../cases/01-cloud-architecture/D1-001-secure-segmented-vpc-foundation/README.md) for the Level 1 design and updated code contract. Fictional manufacturing scenario; no real customer, account or network.

## Business objective
A manufacturing group needs a cloud network for a supplier-facing quality portal. Existing plant and ERP systems must remain private. Design a repeatable two-AZ network with separate entry, private app and isolated data tiers. It becomes the dependency for hybrid DNS, network connectivity, workloads, automation and security.

## Requirements and illustrative inputs
- Proposed Region ap-northeast-1 (Tokyo); official account/Region approval pending.
- Example VPC 10.60.0.0/16. Public 10.60.0.0/24, 10.60.1.0/24; app 10.60.10.0/24, 10.60.11.0/24; data 10.60.20.0/24, 10.60.21.0/24. Check overlap with actual systems before any change; fictional ranges only.
- Public entry has default route to IGW; private app/data tiers have no direct internet default route. Production may require controlled per-AZ egress or endpoints; compare and isolate data.
- Future ALB receives TLS, app SG permits only ALB SG, data SG permits only app SG; no internet SSH/RDP; no load balancer, instances or database in initial L2 networking lab.
- Acceptance (expected): six non-overlapping subnet associations across two AZs, explicit route tables, no direct internet route/public IP for private tiers, no inbound data exposure, deterministic module outputs. No availability or live connectivity claims without workloads and tests.

## Domain mapping
Primary 1.4.2; supporting 1.4.3, 2.1.3, 3.2.2, 5.1.1 and 5.1.2 introduced, with deeper coverage in other case owners.

| Technology | Role | Trade-off |
|---|---|---|
| VPC / subnets / routing | Isolation and traffic path | Shared VPC only after tenancy/ownership review |
| Security groups | Stateful resource interfaces | NACL stateless subnet control, not replacement |
| IGW | Internet route for public entry | Private-only if not needed |
| NAT / endpoints | Controlled outbound access (future) | NAT and interface endpoints cost; gateway endpoints for supported services |
| IPAM | Central address governance | Simple CIDR plan first |
| Flow Logs | Network telemetry | Retention and ingestion cost |

## Level boundaries
[Current diagram](../diagrams/D1-001-current.mmd), [target](../diagrams/D1-001-target.mmd). L1 diagram, CIDR plan, module design, mock tests only. L2 candidate six-subnet VPC, route tables and security groups; no NAT/TGW, EIP, EC2, ALB, DB, interface endpoints, traffic logs by default; structural testing only. L3 future ALB, two-AZ app/data, controlled egress, logs, central governance and DR decisions. Later cases build these workload components.

## Implementation roadmap
1. Requirements, IP plan, current/target diagrams, route matrix, ADRs, threat model.
2. Learn HCL variables, locals, outputs, functions, cidrsubnet, maps, for_each, providers and module structure.
3. Build reusable module and sandbox root; select compatible Terraform/provider versions, lock dependencies; design backend separately.
4. Offline fmt, init -backend=false, validate, mock tests, policy checks. Verify expected CIDRs, AZ mapping, routes and no broad ingress.
5. Review cost model, exact plan, account and Region; separate approval before live calls or L2 provisioning. Verify observed configuration if approved.
6. Record configuration evidence, route/security checks, cleanup after approved destroy plan; confirm no residue/billing.
7. Document ADRs, security/risk register, six-pillar evaluation and learning progress.

## Costs
L1 no AWS provisioning; local or CI usage may have separate costs. Proposed L2 max duration 2 hours (not approved), exact region/usage and budget to verify via AWS Pricing Calculator; no assumed free tier. L3 730-hours/month model for ALB/app/database/NAT/endpoints/logs/backup/transfer/KMS; estimate before approval.

## Outcomes
Explain CIDR, route precedence, security groups vs NACLs, availability zones, ingress/egress, module architecture, Terraform plan and security/cost trade-offs. Understand dependencies for TGW, hybrid DNS, workloads, GitHub CI/CD and DR. Design approval is not permission for deployment or publication.
