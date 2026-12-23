# ADR-002 — No external private egress or remote state in Level 1

Status: Proposed for Level 1 design review | Date: 2026-12-23

Context: No workload requires downloads, secret retrieval, AWS API calls or general internet egress during a network-only exercise.

Decision: Only public entry has IGW route; no private NAT or endpoints. No remote state bootstrap or AWS authentication. Prepare controlled egress and secure S3 native state locking in later cases.

Alternatives: NAT provides broad outbound connectivity but introduces hourly/data charges and dependence; gateway/interface endpoints suit supported private service paths but have service constraints and potentially charges; remote state enables collaboration but requires access, encryption and recovery controls.

Consequences: App/data cannot initiate external traffic under baseline; future AWS API access and patching require reconsideration. Local state/plan remains confidential and uncommitted. Level 1 code cannot prove reachability.

Verification: Text-level review for prohibited resources; mock tests pending. A live plan requires separate approval.
