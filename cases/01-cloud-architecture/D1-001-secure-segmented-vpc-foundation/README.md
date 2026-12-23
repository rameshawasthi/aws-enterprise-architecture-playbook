# D1-001 — Secure Segmented VPC Foundation

**Code Prepared | Level 1 | P0 | Foundation | Fictional manufacturing scenario.**
No live customer, employer, AWS account or deployment. Terraform schema and mocked tests pending.

## Executive summary

A fictional manufacturing group plans a supplier quality-document portal. Plant systems and ERP must remain private; the new portal needs an independent cloud network that supports controlled ingress, future application and database layers, and extensible hybrid connectivity. Establish a bounded, repeatable network contract before adding applications or connected enterprise networks.

## Business requirements and success measures

- Separate the supplier-facing entry, application and data tiers across two AZs.
- No automatic public IPv4 addresses, no private internet default route, no broad inbound SSH/RDP, and narrowly scoped future SG-to-SG access.
- Six unique /24 subnets contained within a fictional /16, three explicit route tables and six associations; deterministic outputs for downstream modules.
- Data and application remain inaccessible from public internet by design; runtime isolation and reachability require later workload tests.
- Proposed Region: Tokyo, ap-northeast-1; illustrative AZ names ap-northeast-1a / 1c not verified against an account. Example supplier source 203.0.113.0/24 is a documentation-only address, not actual vendor IP.
- No application load, SLA, RTO/RPO or actual network IPAM inventory supplied. Validate against enterprise IP plan, capacity, AZ IDs and quotas before live planning. Existing plant and ERP boundaries are conceptual, not observed.

## Current and proposed architecture

[Current](../../../diagrams/D1-001-current.mmd) | [Network contract](../../../diagrams/D1-001-level1.mmd) ([PNG](../../../diagrams/D1-001-level1.png), [SVG](../../../diagrams/D1-001-level1.svg), [editable DOT](../../../diagrams/D1-001-level1.dot)) | [Future reference](../../../diagrams/D1-001-target.mmd)

| Subnet key | AZ | CIDR | Route table | Automatic public IP |
| --- | --- | --- | --- | --- |
| public-1 | 1a | 10.60.0.0/24 | public | Off |
| public-2 | 1c | 10.60.1.0/24 | public | Off |
| app-1 | 1a | 10.60.10.0/24 | app | Off |
| app-2 | 1c | 10.60.11.0/24 | app | Off |
| data-1 | 1a | 10.60.20.0/24 | data | Off |
| data-2 | 1c | 10.60.21.0/24 | data | Off |

VPC 10.60.0.0/16 has 65,536 total IPv4 addresses; six /24 allocations each contain 256, with 251 individually usable under standard AWS subnet reservations (1,506 across six). This is not an application capacity guarantee. Each table has AWS local 10.60.0.0/16 routing; only public has 0.0.0.0/0 → IGW. Local routing permits a path between tiers; SGs and, if justified, custom NACLs enforce policy. Public is a route classification, not proof of public exposure.

## Intended application flow (future only)

Supplier CIDR → public ALB TCP 443 (ACM TLS, optional WAF) → private app TCP 8443 over TLS → database TCP 5432 with TLS and authentication. Cross-AZ flows are allowed by the same tier SGs; assess transfer costs. Use DNS, health checks, scaling, authentication and database network/security controls in subsequent cases. Supplier identity is distinct from workforce IAM. No ALB, targets, database or DNS records exist. No route from the plant or ERP is configured.

| Initiator | Destination | Rule |
| --- | --- | --- |
| Approved supplier range | Entry SG | HTTPS 443 inbound |
| Entry SG | App SG | TCP 8443 outbound and corresponding app ingress |
| App SG | Data SG | TCP 5432 outbound and corresponding data ingress |
| Data SG | Any new initiated connection | No explicit outbound |
| Internet | App/data | No inbound rule and no direct internet route |
| Any workload | Public internet | No unrestricted egress rule |
| Unattached default SG | Any | No ingress or egress |

Security groups are stateful; connection return traffic is handled automatically. Default NACL remains permissive; no custom stateless ACLs. AmazonProvidedDNS has special filtering limitations. The default SG adoption is valid only for a new isolated VPC; adopting an existing SG removes old rules and can interrupt workloads. SG standalone rules do not guarantee removal of all unmanaged additions, so future live control includes configuration and drift checks.

## Alternatives and trade-offs

| Decision | Selected | Alternative / trigger |
| --- | --- | --- |
| VPC tenancy | Dedicated workload VPC | Shared VPC when centrally governed subnet ownership is needed |
| IP planning | Fixed illustrative /16 contract | IPAM pools when many accounts/Regions require allocation rules |
| Availability | Two AZs | Single AZ cheaper/simpler for disposable tests, no AZ resilience |
| Egress | No external app/data route | Gateway endpoints for S3/DynamoDB; interface endpoints for supported services; zonal or regional NAT for approved outbound internet after cost/failure review |
| Filtering | Explicit tier SGs | Custom NACL for stateless defense in depth; Network Firewall for inspection after requirements |
| Observability | Design now, no paid log delivery | Flow Logs to controlled destination, CloudTrail/Config; retention, costs and privacy review |

## Terraform implementation

[Reusable module](../../../terraform/modules/vpc/README.md) and [offline example root](../../../terraform/examples/secure-vpc/README.md). Terraform provider 6.74.0 selected from documented resources, compatible version constraints; lock file not generated. Six subnets use for_each and cidrsubnet. Reference-based dependencies, typed validated inputs, named outputs, separate standalone SG rules, tags and an example account allowlist. No remote backend. Terraform fmt/validate/mock suite unexecuted; static independent checks documented separately.

## Threat and failure register

| Risk | Control / response |
| --- | --- |
| CIDR collision with plant/other VPC | IPAM inventory and overlap review before attachment; no hybrid route today |
| Wrong account/Region | Explicit account allowlist, separate roles, future approved identity check |
| Direct ingress to data | SG reference restriction, no public address or external route, negative tests |
| Manual rule drift | Future Config/CloudTrail and regular approved drift review; reconcile only through review |
| AZ failure | Network spans two AZs; future ALB/app/database failover required; no current availability claim |
| Unapproved egress/secret access | No default app/data route; workload roles; approved private endpoints/runtime secrets |
| State loss | Separate encrypted versioned backend and lock; approved recovery; not created |

## AWS Well-Architected review

| Pillar | Design decision | Remaining validation |
| --- | --- | --- |
| Operational excellence | Git-ready HCL, ADRs, deterministic outputs | CI and runtime observability |
| Security | SG trust chain, no broad ingress, no auto public IP, locked default SG | Identity controls, drift, runtime connectivity, WAF/TLS |
| Reliability | Two AZ subnet slots | App/database HA, fault tests, RTO/RPO |
| Performance efficiency | Address headroom, no unnecessary NAT | Traffic profile and latency metrics |
| Cost optimization | No chargeable workload or optional gateway/endpoint resources in baseline | Pricing and budget review before live changes |
| Sustainability | Avoid idle compute and optional gateways | Workload utilization and resource sizing |

## Cost, deployment and cleanup boundaries

L1 has zero AWS resource provisioning charges; user-local compute or CI can have separate costs. L2 candidate is a time-limited (proposed maximum two hours), empty six-subnet VPC with IGW/tables/SGs. No NAT, EIP, IPv4 public allocations, ALB, EC2, RDS, endpoints, IPAM Advanced or traffic logs by default. No AWS pricing guarantee or approval. Confirm pricing and account settings before any lab. L3 reference monthly estimate: Tokyo, 730 hours, quantity and workload variables. Calculate ALB hourly + LCU usage, app compute hours + storage, DB hours + storage/I/O/backup, NAT hours per AZ or regional NAT billing by configured AZ + GB processed, public IPv4 hours, endpoints, cross-AZ/Region/Internet transfer, logs ingestion and retention, backup/KMS, tax separately. Without workload volume and selected products, no defensible total. [AWS calculator](https://calculator.aws/) and [VPC pricing](https://aws.amazon.com/vpc/pricing/).

Approval sequence: verified offline tests → threat review → budget/quota/IPAM/target-account review → approved scoped live plan and review → separate deployment approval (not granted). No AWS plan or apply in this Sprint. Future cleanup: approved destroy plan after dependency inventory, ensure no workloads/ENIs/endpoint/route dependencies, destroy only intended lab, confirm subnet/VPC/IGW/SG absence and retained resources, check billing lag. Roll back configuration in a reviewed change; never revert state alone or use unreviewed destroy. Default SG is removed with VPC, not independently.

## Test matrix

| ID | Test | Expected | State |
| --- | --- | --- | --- |
| ST-01 | CIDR membership, uniqueness and reservations | Six non-overlapping /24s, 251 usable each | Independent local reference calculation |
| ST-02 | Structural checks | No compute/NAT/endpoint/credentials; one external route | Independent text-level check |
| TF-01 | Terraform fmt/init/validate | Valid syntax and provider schema | Pending |
| TF-02 | Mock plan tests | CIDRs, AZs, public-IP off, associations, rules | Prepared; not executed |
| TF-03 | Mock negative tests | Invalid inputs rejected | Prepared; not executed |
| RT-01 | Actual positive/negative traffic | Approved 443/8443/5432 paths only | Deferred; requires workloads and approval |
| RT-02 | AZ failure, recovery and monitoring | Measured RTO/RPO against agreed targets | Deferred |

## Progression / interview prompts

Explain why a route alone does not grant access; SG versus NACL; why the private app cannot access the internet; how two AZs differ from actual workload HA; when to use endpoints versus NAT; Terraform root versus child module. Next: review prerequisites and design multi-account landing zone. See [ADR 001](adr/ADR-001-network-segmentation.md) and [ADR 002](adr/ADR-002-egress-and-state.md).

## References

[AWS VPC route tables](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Route_Tables.html), [subnet sizing](https://docs.aws.amazon.com/vpc/latest/userguide/subnet-sizing.html), [VPC infrastructure security](https://docs.aws.amazon.com/vpc/latest/userguide/infrastructure-security.html), [NAT pricing](https://docs.aws.amazon.com/vpc/latest/userguide/nat-gateway-pricing.html), [Terraform mocks](https://developer.hashicorp.com/terraform/language/tests/mocking), [SAP-C03 Domain 1](https://docs.aws.amazon.com/aws-certification/latest/solutions-architect-professional-03/solutions-architect-professional-03-domain1.html).
