# Secure segmented VPC module (D1-001)

**Status: Code Prepared; Terraform CLI and AWS runtime validation pending.** New VPCs only. Do not adopt existing VPCs or default security groups with this module.

This module accepts one canonical RFC1918 IPv4 /16, an ordered pair of distinct AZ names, a name prefix, an approved supplier CIDR (/24 or narrower), and required project tags. It creates a two-AZ, three-tier layout using /24s and stable keys. Provider configuration and dependency locking belong to the calling root.

| Tier | Slot numbers | Routes | Future SG |
| --- | --- | --- | --- |
| Public entry | 0, 1 | VPC local + IPv4 default to IGW | Supplier CIDR TCP 443 in; app TCP 8443 out |
| Private app | 10, 11 | VPC local only | Entry TCP 8443 in; data TCP 5432 out |
| Isolated data | 20, 21 | VPC local only | App TCP 5432 in; no initiated egress |

All automatic public IPv4 assignment is disabled; public refers to routing, not an assigned public address. The default SG is adopted with no rules. AWS default NACL remains unchanged; it allows traffic at subnet level, so SGs are essential when workloads are attached. VPC DNS support is enabled; SGs are not a DNS firewall for AmazonProvidedDNS. No workloads, NAT, endpoints, flow logs, IPAM pool, IPv6, custom NACL or regional DR are created. External connectivity and logging are follow-on decisions.

Outputs: VPC ID, subnet IDs/CIDRs/AZs/public-IP settings, route table IDs and tier SG IDs. Changing AZ order or CIDRs can cause replacements; review exact plan before changing stable keys. AZ letters are example account mappings; use AZ IDs for cross-account physical-zone alignment. Before live approval, verify address overlap, AZ availability, quotas, source CIDR, ownership, current provider release, lock file and policies.

Tests are plan-only with a mocked AWS provider. They validate configuration intent, not AWS reachability, runtime SG behavior or availability. Run only after reviewing tests. See the [example root](../../examples/secure-vpc/README.md).

References: [AWS VPC routing](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Route_Tables.html), [SG rules](https://registry.terraform.io/providers/hashicorp/aws/6.74.0/docs/resources/vpc_security_group_ingress_rule), [default SG adoption behavior](https://registry.terraform.io/providers/hashicorp/aws/6.74.0/docs/resources/default_security_group).
