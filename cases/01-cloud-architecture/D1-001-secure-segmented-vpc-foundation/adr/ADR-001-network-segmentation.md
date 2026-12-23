# ADR-001 — Three tiers across two AZs

Status: Proposed for Level 1 design review | Date: 2026-12-23

Context: A fictional supplier portal needs dedicated entry, private app and isolated data networks. Hybrid connections are not yet specified.

Decision: Use one RFC1918 /16, six /24 subnets, tier-keyed route tables, default SG lockdown, scoped future SG chain, and no automatic public IPv4. Use two illustrative AZs; validate physical AZ mapping and enterprise address conflicts before any live plan.

Alternatives: One flat subnet reduces administrative effort but weakens segmentation and AZ separation. Shared VPC supports central network ownership but introduces cross-account governance dependencies.

Consequences: More route/security objects and IP planning; no proof of workload HA; local routing still connects tiers and requires workload controls. Changing CIDR/AZ slot order may require replacement.

Verification: Independent address contract check, prepared mock plan tests, later approved runtime test.
