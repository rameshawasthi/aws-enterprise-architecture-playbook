# Enterprise use case roadmap

**Phase 0 review baseline — 2026-12-23.** 84 core cases plus 4 optional extensions. All cases are fictional, not client deployments. P0 foundation; P1 core; P2 integration/advanced; P3 specialized; P4 optional. Prerequisites override priority. Every case begins at Level 1; optional labs are not approved. No arbitrary project cap. Skill references use the official [SAP-C03 exam guide](https://docs.aws.amazon.com/aws-certification/latest/solutions-architect-professional-03.html).

| Domain | Weight | Cases |
| --- | --- | --- |
| Architecture Design and Implementation Built for the Cloud | 25% | 36 |
| Security, Compliance, and Governance | 25% | 13 |
| Cost-Optimized Architecture Design | 15% | 11 |
| Resilience, Migration, and Business Continuity | 15% | 11 |
| Operational Excellence and Automation | 20% | 13 |
| Optional enterprise extensions | Not counted | 4 |

## D1: Architecture Design and Implementation Built for the Cloud

| ID / case | Fictional sector & business objective | SAP-C03 skills | Key technologies | Terraform engineering focus | Difficulty / priority / candidate lab | Prerequisites |
| --- | --- | --- | --- | --- | --- | --- |
| [D1-001 — Secure segmented VPC foundation](cases/01-cloud-architecture/D1-001-secure-segmented-vpc-foundation/README.md) | Manufacturing: Build an isolated cloud network for a new supplier portal without exposing internal tiers. | 1.4.2 | VPC, IPAM, subnets, route tables, security groups, NACLs, Flow Logs | HCL, providers, variables, locals, cidrsubnet, for_each, outputs, modules | Foundation / P0 / Optional small lab | - |
| [D1-002 — Hub-and-spoke multi-account networking](cases/01-cloud-architecture/D1-002-hub-and-spoke-multi-account-networking/README.md) | Enterprise IT: Connect business-unit networks under centrally controlled segmentation. | 1.4.1 | Transit Gateway, RAM, VPC peering, Cloud WAN | provider aliases, for_each, routing modules | Advanced / P1 / Design only initially | D1-001,D2-001 |
| [D1-003 — Redundant hybrid connectivity](cases/01-cloud-architecture/D1-003-redundant-hybrid-connectivity/README.md) | Manufacturing: Keep plant-to-cloud traffic available when a carrier or tunnel fails. | 1.3.1 | Direct Connect, DX Gateway, Site-to-Site VPN, Transit Gateway | route variables, provider aliases, data sources | Advanced / P1 / Design only initially | D1-002 |
| [D1-004 — Hybrid DNS and private service discovery](cases/01-cloud-architecture/D1-004-hybrid-dns-and-private-service-discovery/README.md) | Enterprise IT: Let cloud and data-center teams resolve private records without exposing internal DNS. | 1.3.4 | Route 53 Resolver, private hosted zones, RAM | for_each, data sources, dependencies | Intermediate / P1 / Design only initially | D1-002 |
| [D1-005 — Private service publishing and network perimeter](cases/01-cloud-architecture/D1-005-private-service-publishing-and-network-perimeter/README.md) | Banking: Expose an internal API to approved partner VPCs without extending network trust. | 1.4.1,1.4.3 | PrivateLink, VPC endpoints, endpoint services, NLB, Flow Logs | endpoint modules, policy JSON, conditional variables | Advanced / P1 / Optional small lab | D1-001,D2-004 |
| [D1-006 — Centralized traffic inspection and controlled egress](cases/01-cloud-architecture/D1-006-centralized-traffic-inspection-and-controlled-egress/README.md) | Energy: Inspect cloud transit flows and enforce approved outbound destinations. | 1.4.3 | Network Firewall, Gateway Load Balancer, Transit Gateway, NAT Gateway, Flow Logs | route symmetry, firewall policy modules, maps | Advanced / P1 / Design only initially | D1-002 |
| [D1-007 — IPv6 and dual-stack modernization](cases/01-cloud-architecture/D1-007-ipv6-and-dual-stack-modernization/README.md) | Retail: Enable IPv6 customers and private workloads while preserving IPv4 compatibility. | 1.4.4 | VPC, IPv6, egress-only internet gateway, DNS64, NAT64, CloudFront | cidrsubnet, conditions, dual-stack outputs | Advanced / P2 / Optional small lab | D1-001 |
| [D1-008 — Global traffic routing and regional affinity](cases/01-cloud-architecture/D1-008-global-traffic-routing-and-regional-affinity/README.md) | Retail: Route international shoppers to healthy regional entry points with controlled failover. | 1.4.5 | Route 53, Global Accelerator, ALB, NLB, ARC | provider aliases, health-check dependencies | Advanced / P2 / Design only initially | D1-001 |
| [D1-009 — Stateless resilient web tier](cases/01-cloud-architecture/D1-009-stateless-resilient-web-tier/README.md) | Retail: Replace host-local sessions with a scalable, replaceable application tier. | 1.1.2,1.1.10 | EC2, ALB, ASG, launch templates, DynamoDB, ElastiCache, RDS | modules, launch template, user_data, lifecycle | Intermediate / P1 / Optional small lab | D1-001 |
| [D1-010 — Reliable asynchronous order processing](cases/01-cloud-architecture/D1-010-reliable-asynchronous-order-processing/README.md) | Retail: Buffer bursts and make fulfilment retries idempotent without duplicating shipments. | 1.1.1 | SQS Standard/FIFO, SNS, EventBridge, Lambda, DynamoDB, DLQ | resource dependencies, policy documents, queue modules | Intermediate / P1 / Optional small lab | D1-001 |
| [D1-011 — Serverless document and telemetry processing](cases/01-cloud-architecture/D1-011-serverless-document-and-telemetry-processing/README.md) | Energy: Process uploaded inspection data with elastic event-triggered compute and queryable outputs. | 1.1.3,1.5.2 | S3, Lambda, Kinesis Data Streams, Firehose, Glue, Athena | event source mappings, IAM, bucket notifications | Intermediate / P1 / Optional small lab | D1-010 |
| [D1-012 — Durable workflow orchestration](cases/01-cloud-architecture/D1-012-durable-workflow-orchestration/README.md) | Manufacturing: Coordinate quality approvals and retries with traceable long-running workflow state. | 1.1.4 | Step Functions Standard/Express, Lambda durable functions, EventBridge | jsonencode, state machine, IAM, outputs | Intermediate / P1 / Optional small lab | D1-010 |
| [D1-013 — Cross-account event routing](cases/01-cloud-architecture/D1-013-cross-account-event-routing/README.md) | Enterprise IT: Deliver approved operational events across accounts and Regions without centralized credentials. | 1.1.5 | EventBridge buses, rules, cross-account policies, DLQ | aliased providers, resource policies, modules | Advanced / P2 / Optional small lab | D1-010,D2-003 |
| [D1-014 — ECS service platform](cases/01-cloud-architecture/D1-014-ecs-service-platform/README.md) | Retail: Run scalable container services with managed compute and service discovery. | 1.1.6,1.1.9,1.1.10 | ECS, Fargate, ECR, ALB, Application Auto Scaling | container definitions, module composition, dynamic blocks | Intermediate / P1 / Optional small lab | D1-009,D5-004 |
| [D1-015 — EKS platform and workload identity](cases/01-cloud-architecture/D1-015-eks-platform-and-workload-identity/README.md) | Manufacturing: Establish a shared Kubernetes platform with safe workload isolation and autoscaling. | 1.1.6,1.1.9,1.1.10,2.1.2 | EKS, ECR, Pod Identity, IRSA, AWS Load Balancer Controller, HPA, Karpenter | providers, kubernetes/helm integration, dependencies, environment roots | Advanced / P2 / Design only initially | D1-001,D2-003,D5-004 |
| [D1-016 — Service-to-service connectivity](cases/01-cloud-architecture/D1-016-service-to-service-connectivity/README.md) | Enterprise IT: Connect independently deployed microservices with service discovery and access controls. | 1.1.7 | VPC Lattice, ECS Service Connect, CloudWatch | service network modules, associations, provider aliases | Advanced / P2 / Design only initially | D1-014 |
| [D1-017 — Container image governance](cases/01-cloud-architecture/D1-017-container-image-governance/README.md) | Enterprise IT: Prevent untrusted or obsolete images from entering application environments. | 1.1.8,5.2.2 | ECR, Inspector, signing, lifecycle policies | policy JSON, module versioning, lifecycle | Intermediate / P1 / Optional small lab | D5-002 |
| [D1-018 — Serverless API ingress and real-time updates](cases/01-cloud-architecture/D1-018-serverless-api-ingress-and-real-time-updates/README.md) | Energy: Deliver authenticated operational alerts to field engineers with live status updates. | 1.1.10,1.1.12 | API Gateway REST/HTTP/WebSocket, Lambda, DynamoDB, Cognito | API routes via for_each, integration dependencies | Intermediate / P2 / Optional small lab | D1-010,D2-002 |
| [D1-019 — Edge delivery and web protection](cases/01-cloud-architecture/D1-019-edge-delivery-and-web-protection/README.md) | Retail: Deliver catalog content globally while keeping the origin private and managing bot traffic. | 1.1.11,1.4.3 | CloudFront, OAC, CloudFront Functions, Lambda@Edge, WAF, S3, Shield | provider alias for global resources, origin policy | Intermediate / P1 / Optional small lab | D1-001 |
| [D1-020 — Multi-tenant SaaS isolation](cases/01-cloud-architecture/D1-020-multi-tenant-saas-isolation/README.md) | Enterprise IT: Isolate customer records and authorization context in a shared application platform. | 1.1.13 | Cognito, API Gateway, DynamoDB, Aurora, KMS, Verified Permissions | tenant configuration map, policies, validations | Advanced / P2 / Optional small lab | D1-018,D2-002,D2-005 |
| [D1-021 — Enterprise managed generative AI integration](cases/01-cloud-architecture/D1-021-enterprise-managed-generative-ai-integration/README.md) | Manufacturing: Provide a text summarization capability with centrally managed model access. | 1.2.1 | Bedrock, IAM, PrivateLink, CloudWatch | provider support checks, IAM, variables | Advanced / P2 / Design only initially | D2-001,D2-003,D2-012 |
| [D1-022 — Governed knowledge retrieval (RAG)](cases/01-cloud-architecture/D1-022-governed-knowledge-retrieval-rag/README.md) | Enterprise IT: Retrieve approved engineering procedures with document-level authorization and citations. | 1.2.4 | Bedrock Knowledge Bases, S3, vector store, OpenSearch | provider capability check, IAM, bucket modules | Advanced / P2 / Design only initially | D1-021,D2-012 |
| [D1-023 — Tool-connected AI agent platform](cases/01-cloud-architecture/D1-023-tool-connected-ai-agent-platform/README.md) | Energy: Let an assistant propose maintenance tickets through constrained tools and approvals. | 1.2.2 | Bedrock AgentCore, Knowledge Bases, Lambda, Step Functions | module contracts, least-privilege roles, integrations | Advanced / P3 / Design only initially | D1-022,D2-012 |
| [D1-024 — Industrial ML inference architecture](cases/01-cloud-architecture/D1-024-industrial-ml-inference-architecture/README.md) | Manufacturing: Serve machine inspection predictions with explicit latency and throughput requirements. | 1.2.3 | SageMaker AI endpoints, S3, ECR, CloudWatch | endpoint config, scaling variables, model versions | Advanced / P3 / Design only initially | D1-011,D1-017 |
| [D1-025 — Hybrid file synchronization and managed transfer](cases/01-cloud-architecture/D1-025-hybrid-file-synchronization-and-managed-transfer/README.md) | Manufacturing: Move plant files securely and retain familiar local access when necessary. | 1.3.2 | DataSync, Storage Gateway, Transfer Family, S3, FSx, EFS | agent prerequisites, location/task resources, bucket policies | Intermediate / P1 / Design only initially | D1-003 |
| [D1-026 — Legacy messaging and integration modernization](cases/01-cloud-architecture/D1-026-legacy-messaging-and-integration-modernization/README.md) | Manufacturing: Integrate a legacy ERP interface without rewriting the core transaction system. | 1.3.3 | Amazon MQ, API Gateway, Lambda, SQS, EventBridge, AppFlow | integration variables, secret references, dependencies | Advanced / P2 / Design only initially | D1-010,D1-018 |
| [D1-027 — Hybrid compute and edge placement](cases/01-cloud-architecture/D1-027-hybrid-compute-and-edge-placement/README.md) | Manufacturing: Keep latency-sensitive production control close to equipment while using cloud services centrally. | 1.3.5 | Outposts, Local Zones, ECS Anywhere, EKS Anywhere | provider aliases, placement inputs, manual dependencies | Advanced / P3 / Design only | D1-003 |
| [D1-028 — Governed data lake and lakehouse](cases/01-cloud-architecture/D1-028-governed-data-lake-and-lakehouse/README.md) | Energy: Unify structured and unstructured data with queryable zones and controlled table access. | 1.5.1,1.5.7 | S3, Glue Data Catalog, Lake Formation, Athena, Iceberg, Redshift Spectrum | for_each buckets, policy matrices, catalog modules | Advanced / P2 / Optional small lab | D1-011,D2-004 |
| [D1-029 — Streaming and batch analytics at scale](cases/01-cloud-architecture/D1-029-streaming-and-batch-analytics-at-scale/README.md) | Retail: Compare managed streaming and warehouse processing for sales and inventory data. | 1.5.2 | MSK, Kinesis, Managed Service for Apache Flink, EMR, Redshift, AppFlow, OpenSearch | module composition, capacity parameters, subnet and security inputs | Advanced / P2 / Design only initially | D1-011,D1-028 |
| [D1-030 — Purpose-built database choice and schema access](cases/01-cloud-architecture/D1-030-purpose-built-database-choice-and-schema-access/README.md) | Enterprise IT: Choose relational, key-value, document, graph, time-series and analytics stores based on access patterns. | 1.5.3 | RDS, Aurora, DynamoDB, DocumentDB, Neptune, Keyspaces, Timestream, Redshift | config maps, input validation, data sources | Advanced / P1 / Optional small lab | D1-001 |
| [D1-031 — Database high availability and read scaling](cases/01-cloud-architecture/D1-031-database-high-availability-and-read-scaling/README.md) | Banking: Maintain transaction service through AZ failures and isolate read traffic. | 1.5.4 | RDS Multi-AZ, Aurora replicas, RDS Proxy, DynamoDB global tables | provider aliases, lifecycle protection, subnet groups | Advanced / P2 / Design only initially | D1-030 |
| [D1-032 — Enterprise storage selection and performance](cases/01-cloud-architecture/D1-032-enterprise-storage-selection-and-performance/README.md) | Manufacturing: Select object, block and shared file storage for engineering files and compute workloads. | 1.5.5 | S3, EBS, EFS, FSx for Windows/Lustre/ONTAP/OpenZFS | storage modules, sizing validations, encryption | Intermediate / P1 / Optional small lab | D1-001 |
| [D1-033 — Application caching and hot-key mitigation](cases/01-cloud-architecture/D1-033-application-caching-and-hot-key-mitigation/README.md) | Retail: Reduce latency and database load without returning stale critical data. | 1.5.6 | ElastiCache, MemoryDB, DAX, DynamoDB | cache parameter inputs, security groups, module outputs | Intermediate / P2 / Design only initially | D1-030 |
| [D1-034 — Secure inter-company data collaboration](cases/01-cloud-architecture/D1-034-secure-inter-company-data-collaboration/README.md) | Banking: Allow partners to query approved data without sharing raw customer records. | 1.5.7 | Lake Formation, Glue, AWS Clean Rooms, RAM, Athena | cross-account providers, LF grants, data sources | Advanced / P3 / Design only initially | D1-028,D2-004 |
| [D1-035 — High-throughput and HPC compute placement](cases/01-cloud-architecture/D1-035-high-throughput-and-hpc-compute-placement/README.md) | Energy: Select compute placement and batch orchestration to handle simulations within a deadline. | 1.1.9,1.5.5 | EC2 placement groups, EFA, Auto Scaling, FSx for Lustre, AWS Batch (comparison only) | compute maps, placement, capacity and throughput variables | Advanced / P2 / Design only initially | D1-032,D3-001 |
| [D1-036 — Large-object ingestion and cross-account transfer](cases/01-cloud-architecture/D1-036-large-object-ingestion-and-cross-account-transfer/README.md) | Manufacturing: Transfer large engineering deliverables efficiently and verify integrity, ownership and secure access. | 1.3.2,1.5.5 | S3 multipart upload, Transfer Acceleration, S3 Batch Operations, DataSync, S3 replication | bucket modules, ownership controls, checksums, lifecycle | Intermediate / P1 / Optional small lab | D1-032,D2-004 |

## D2: Security, Compliance, and Governance

| ID / case | Fictional sector & business objective | SAP-C03 skills | Key technologies | Terraform engineering focus | Difficulty / priority / candidate lab | Prerequisites |
| --- | --- | --- | --- | --- | --- | --- |
| [D2-001 — Governed multi-account landing zone](cases/02-security-governance/D2-001-governed-multi-account-landing-zone/README.md) | Enterprise IT: Separate workloads, log archive and audit accounts with standardized account provisioning. | 2.3.1,2.3.3,2.3.4 | Organizations, Control Tower, Account Factory, RAM, SCP, RCP | multi-account roots, provider aliases, policy generation | Advanced / P0 / Design only; no organization changes | - |
| [D2-002 — Workforce and customer federation](cases/02-security-governance/D2-002-workforce-and-customer-federation/README.md) | Banking: Use existing workforce identities and customer identity with distinct authorization boundaries. | 2.1.1,2.1.2 | IAM Identity Center, SAML, OIDC, SCIM, Cognito, Verified Permissions | identity config, policy documents, test inputs | Intermediate / P1 / Design only initially | D2-001 |
| [D2-003 — Cross-account IAM and workload identities](cases/02-security-governance/D2-003-cross-account-iam-and-workload-identities/README.md) | Enterprise IT: Give services and CI jobs temporary least-privilege access without access keys. | 2.1.3,2.1.5 | IAM, STS, IAM Roles Anywhere, OIDC, IAM Access Analyzer | assume_role, trust policy, provider aliases, jsonencode | Intermediate / P0 / Optional small lab | - |
| [D2-004 — Data perimeter and external access validation](cases/02-security-governance/D2-004-data-perimeter-and-external-access-validation/README.md) | Banking: Prevent trusted data from being accessed by untrusted identities, networks or accounts. | 2.1.4,2.4.1 | Access Analyzer, S3 bucket policies, VPC endpoint policies, Verified Access, RCP | policy conditions, least-privilege tests, data sources | Advanced / P1 / Optional small lab | D2-003,D1-001 |
| [D2-005 — Key management and encryption at rest](cases/02-security-governance/D2-005-key-management-and-encryption-at-rest/README.md) | Banking: Separate key administration from data access and test recovery across accounts. | 2.2.1,2.4.1 | KMS, S3 SSE-KMS, EBS, RDS, grants | kms modules, policy documents, key aliases, lifecycle | Intermediate / P1 / Optional small lab | D2-003 |
| [D2-006 — Certificate and encrypted transport architecture](cases/02-security-governance/D2-006-certificate-and-encrypted-transport-architecture/README.md) | Enterprise IT: Standardize TLS issuance and renewal for internal and external applications. | 2.2.2 | ACM, Private CA, TLS, ALB, CloudFront, VPN, MACsec | certificate validation, DNS records, provider aliases | Intermediate / P1 / Design only initially | D1-001 |
| [D2-007 — Regulated HSM and post-quantum readiness](cases/02-security-governance/D2-007-regulated-hsm-and-post-quantum-readiness/README.md) | Banking: Assess cryptographic isolation and a phased migration to quantum-resistant primitives. | 2.2.3,2.2.4 | CloudHSM, KMS, ML-DSA, ML-KEM, TLS | design-only provider checks, key policy review | Advanced / P3 / Design only | D2-005,D2-006 |
| [D2-008 — Central security logging and threat detection](cases/02-security-governance/D2-008-central-security-logging-and-threat-detection/README.md) | Energy: Detect threats across accounts and preserve evidence in a controlled archive. | 2.3.2,2.4.3 | CloudTrail, Config, GuardDuty, Security Hub CSPM, Security Lake, S3, KMS, Macie | organization aggregation, policy JSON, delegated admins | Advanced / P1 / Design only initially | D2-001,D2-005 |
| [D2-009 — Compliance as code and resource guardrails](cases/02-security-governance/D2-009-compliance-as-code-and-resource-guardrails/README.md) | Banking: Detect drift from security baselines and enforce approved resource settings. | 2.3.4,2.3.5 | SCP, RCP, Config rules, Security Hub CSPM, CloudFormation Hooks | policy-as-code tests, drift handling, validation | Advanced / P1 / Design only initially | D2-001,D5-003 |
| [D2-010 — Vulnerability and patch governance](cases/02-security-governance/D2-010-vulnerability-and-patch-governance/README.md) | Manufacturing: Find vulnerable fleet assets and implement controlled patch windows. | 2.3.6 | Inspector, Systems Manager Patch Manager, Maintenance Windows, ECR | patch baseline, associations, tagging, IAM | Intermediate / P1 / Optional small lab | D2-003,D1-009 |
| [D2-011 — Regulated data residency and audit evidence](cases/02-security-governance/D2-011-regulated-data-residency-and-audit-evidence/README.md) | Banking: Restrict data movement and establish evidence for a fictional risk audit. | 2.4.2,2.4.3,2.4.4,2.4.5,2.4.6 | Organizations, Config, CloudTrail, KMS, Artifact, security controls | region validation, policy tests, evidence metadata | Advanced / P2 / Design only | D2-008,D2-009 |
| [D2-012 — Responsible AI guardrails and approvals](cases/02-security-governance/D2-012-responsible-ai-guardrails-and-approvals/README.md) | Energy: Prevent prohibited content and unapproved tool actions with accountable human oversight. | 2.5.1,2.5.2,2.5.3 | Bedrock Guardrails, AgentCore Identity, Verified Permissions, Step Functions | policy validation, bounded permissions, test harness | Advanced / P2 / Design only initially | D2-003,D2-004 |
| [D2-013 — Secure operator access without inbound administration](cases/02-security-governance/D2-013-secure-operator-access-without-inbound-administration/README.md) | Enterprise IT: Replace direct SSH/RDP access with audited administration and controlled remote access. | 2.1.3,2.1.4 | Systems Manager Session Manager, Client VPN, IAM, VPC endpoints, Verified Access | role and policy docs, endpoint modules, access tests | Intermediate / P1 / Optional small lab | D1-001,D2-003 |

## D3: Cost-Optimized Architecture Design

| ID / case | Fictional sector & business objective | SAP-C03 skills | Key technologies | Terraform engineering focus | Difficulty / priority / candidate lab | Prerequisites |
| --- | --- | --- | --- | --- | --- | --- |
| [D3-001 — Compute purchasing and capacity strategy](cases/03-cost-optimization/D3-001-compute-purchasing-and-capacity-strategy/README.md) | Manufacturing: Match stable and burst demand to purchase models without overcommitting spend. | 3.1.1,3.1.2 | EC2, Savings Plans, Reserved Instances, Capacity Reservations, Spot, Graviton | instance inputs, cost model, launch templates | Intermediate / P1 / Model only unless approved | D1-009 |
| [D3-002 — Rightsizing and elastic capacity economics](cases/03-cost-optimization/D3-002-rightsizing-and-elastic-capacity-economics/README.md) | Retail: Reduce idle capacity while meeting peak traffic performance objectives. | 3.1.3 | Compute Optimizer, CloudWatch, ASG, ECS Fargate Spot | autoscaling settings, maps, monitoring outputs | Intermediate / P1 / Model plus optional lab | D1-009 |
| [D3-003 — AI inference cost and data-transfer economics](cases/03-cost-optimization/D3-003-ai-inference-cost-and-data-transfer-economics/README.md) | Enterprise IT: Model token, inference, caching and regional routing costs under data residency constraints. | 3.1.4,3.2.5 | Bedrock, SageMaker AI, caching, batch inference | usage inputs, cost calculator assumptions | Advanced / P3 / Model only | D1-021,D2-011 |
| [D3-004 — Content delivery economics](cases/03-cost-optimization/D3-004-content-delivery-economics/README.md) | Retail: Improve cache hit ratio and compare delivery, origin and invalidation costs. | 3.2.1 | CloudFront, Origin Shield, S3, ALB | cache policies, invalidation strategy, arithmetic model | Intermediate / P1 / Model plus optional lab | D1-019 |
| [D3-005 — Network transfer and topology cost optimization](cases/03-cost-optimization/D3-005-network-transfer-and-topology-cost-optimization/README.md) | Enterprise IT: Compare NAT, endpoint, peering, TGW and AZ-aware routing charges for a forecast traffic matrix. | 3.2.2,3.2.4 | NAT Gateway, VPC endpoints, PrivateLink, Transit Gateway, Cloud WAN | conditional topology, route modules, cost inputs | Advanced / P1 / Model only | D1-002,D1-005 |
| [D3-006 — Cost-aware multi-Region replication](cases/03-cost-optimization/D3-006-cost-aware-multi-region-replication/README.md) | Retail: Replicate only critical data while meeting agreed recovery objectives. | 3.2.3,3.4.4 | S3 CRR, DynamoDB global tables, Backup, lifecycle | provider aliases, replication rules, retention variables | Advanced / P2 / Model only | D1-031,D4-007 |
| [D3-007 — FinOps allocation, visibility and budget controls](cases/03-cost-optimization/D3-007-finops-allocation-visibility-and-budget-controls/README.md) | Enterprise IT: Allocate shared spend to teams and flag deviations using measurable budget rules. | 3.3.1,3.3.2,3.3.3,3.3.4,3.3.5 | Budgets, Cost Explorer, CUR/Data Exports, Cost Categories, Cost Anomaly Detection, tag policies | default_tags, budget modules, cost allocation tags | Intermediate / P0 / Optional small lab | D2-001 |
| [D3-008 — Lifecycle-based object and file storage economics](cases/03-cost-optimization/D3-008-lifecycle-based-object-and-file-storage-economics/README.md) | Energy: Archive records with lawful retention while matching access frequency and restore requirements. | 3.4.1 | S3 lifecycle, Intelligent-Tiering, Glacier classes, EFS lifecycle | lifecycle rules, validations, cost model | Intermediate / P1 / Optional small lab | D1-032 |
| [D3-009 — Block storage sizing and IOPS economy](cases/03-cost-optimization/D3-009-block-storage-sizing-and-iops-economy/README.md) | Manufacturing: Right-size volume type, throughput and IOPS for critical workloads. | 3.4.2 | EBS gp3, io2, snapshots, Compute Optimizer | volume variables, lifecycle, validations | Intermediate / P1 / Model plus optional lab | D1-032 |
| [D3-010 — Database billing modes and IO optimization](cases/03-cost-optimization/D3-010-database-billing-modes-and-io-optimization/README.md) | Retail: Tune on-demand versus provisioned usage and database capacity across variable workloads. | 3.4.3 | DynamoDB, RDS, Aurora Serverless, Aurora I/O-Optimized, Database Savings Plans | capacity mode variables, conditional resources | Advanced / P2 / Model only initially | D1-030 |
| [D3-011 — Cost-efficient backup and telemetry retention](cases/03-cost-optimization/D3-011-cost-efficient-backup-and-telemetry-retention/README.md) | Enterprise IT: Retain operational evidence within budget while satisfying recovery and investigation requirements. | 3.4.4,3.4.5 | AWS Backup, Data Lifecycle Manager, S3, CloudWatch, X-Ray | retention inputs, log filtering, sampling config | Intermediate / P2 / Model plus optional lab | D4-009,D5-007 |

## D4: Resilience, Migration, and Business Continuity

| ID / case | Fictional sector & business objective | SAP-C03 skills | Key technologies | Terraform engineering focus | Difficulty / priority / candidate lab | Prerequisites |
| --- | --- | --- | --- | --- | --- | --- |
| [D4-001 — Portfolio discovery and migration sequencing](cases/04-resilience-migration/D4-001-portfolio-discovery-and-migration-sequencing/README.md) | Manufacturing: Prioritize a mixed VM estate using dependencies, readiness and migration wave gates. | 4.1.1 | AWS Transform, discovery and assessment tools, MAP, Pricing Calculator | inventory input schema, environment plan, module mapping | Advanced / P1 / Design only | D2-001,D1-003 |
| [D4-002 — Server rehosting and cutover](cases/04-resilience-migration/D4-002-server-rehosting-and-cutover/README.md) | Manufacturing: Rehost supported source systems through replication, verification and reversible cutover. | 4.1.2 | AWS Transform MGN, EC2, EBS, VPC, SSM | target launch template, network variables, evidence | Advanced / P2 / Design only initially | D4-001 |
| [D4-003 — Database and bulk data migration](cases/04-resilience-migration/D4-003-database-and-bulk-data-migration/README.md) | Banking: Move a transactional database with CDC, schema conversion and reconciliation; plan bulk offline alternatives. | 4.1.3 | DMS, DMS Schema Conversion, DataSync, S3, Snowball eligibility/Data Transfer Terminal | replication config, secrets, validation, provider support | Advanced / P2 / Design only initially | D4-001,D1-030 |
| [D4-004 — Managed service replatforming](cases/04-resilience-migration/D4-004-managed-service-replatforming/README.md) | Manufacturing: Move self-managed services to managed compute and databases with minimal application changes. | 4.1.4 | RDS, Aurora, ECS, Lambda, Elastic Beanstalk | module refactoring, import, moved blocks | Intermediate / P2 / Optional small lab | D1-014,D1-030 |
| [D4-005 — Incremental monolith modernization](cases/04-resilience-migration/D4-005-incremental-monolith-modernization/README.md) | Retail: Strangle legacy domains one at a time with reversible traffic routing. | 4.1.5 | API Gateway, ALB, ECS, Lambda, EventBridge | module composition, versioned interfaces | Advanced / P2 / Design only initially | D1-010,D1-014,D1-018 |
| [D4-006 — Mainframe and legacy modernization planning](cases/04-resilience-migration/D4-006-mainframe-and-legacy-modernization-planning/README.md) | Banking: Assess modernization options for legacy programs and incompatible dependencies. | 4.1.6 | AWS Transform, EC2, managed databases, containers | target module contracts, import plan, no blind automation | Advanced / P3 / Design only | D4-001,D4-005 |
| [D4-007 — Multi-Region DR strategy and traffic recovery](cases/04-resilience-migration/D4-007-multi-region-dr-strategy-and-traffic-recovery/README.md) | Banking: Select backup/restore, pilot light, warm standby or active-active from RTO and RPO. | 4.2.1,4.2.4 | Route 53, ARC, Global Accelerator, S3 CRR, Aurora Global Database, DynamoDB global tables | region aliases, separate state, failover plan | Advanced / P2 / Design only | D1-008,D1-031 |
| [D4-008 — Continuous server recovery and DR runbooks](cases/04-resilience-migration/D4-008-continuous-server-recovery-and-dr-runbooks/README.md) | Manufacturing: Replicate critical servers and prove failover/failback procedures. | 4.2.2,4.2.3,4.2.5 | Elastic Disaster Recovery, Resilience Hub, Systems Manager | recovery subnet, recovery inputs, runbook resources | Advanced / P2 / Design only | D4-002,D4-007 |
| [D4-009 — Central backup governance and immutable recovery](cases/04-resilience-migration/D4-009-central-backup-governance-and-immutable-recovery/README.md) | Energy: Protect critical workloads from deletion or ransomware and demonstrate isolated restore. | 4.3.1,4.3.4 | AWS Backup, Vault Lock, S3 Object Lock, EBS snapshot lock, KMS | backup plans, resource tags, lifecycle protections | Advanced / P1 / Design only initially | D2-005,D2-001 |
| [D4-010 — Regional container recovery](cases/04-resilience-migration/D4-010-regional-container-recovery/README.md) | Retail: Recover application services and image artifacts across isolated clusters and Regions. | 4.2.6 | EKS, ECS, ECR replication, Route 53, backup | multi-region roots, versioned deployment inputs | Advanced / P3 / Design only | D1-015,D4-007 |
| [D4-011 — Fault injection and continuity validation](cases/04-resilience-migration/D4-011-fault-injection-and-continuity-validation/README.md) | Manufacturing: Prove that a service meets recovery objectives under controlled component failures. | 4.3.2,4.3.3,4.3.5 | FIS, CloudWatch, ASG, Route 53, Resilience Hub | experiment inputs, stop conditions, state isolation | Advanced / P3 / Design only until separate approval | D4-007,D5-007 |

## D5: Operational Excellence and Automation

| ID / case | Fictional sector & business objective | SAP-C03 skills | Key technologies | Terraform engineering focus | Difficulty / priority / candidate lab | Prerequisites |
| --- | --- | --- | --- | --- | --- | --- |
| [D5-001 — Terraform foundations and safe remote state](cases/05-operational-excellence/D5-001-terraform-foundations-and-safe-remote-state/README.md) | Enterprise IT: Create repeatable environment roots with safe state separation, locking and constrained tooling. | 5.1.1,5.1.3 | S3, KMS, IAM, Terraform; CloudFormation/CDK comparison | init, fmt, validate, plan, HCL, state, lockfile, import, tests | Foundation / P0 / Offline first | - |
| [D5-002 — GitHub Actions CI and short-lived cloud authentication](cases/05-operational-excellence/D5-002-gitlab-ci-and-short-lived-cloud-authentication/README.md) | Enterprise IT: Design a reviewable pipeline that validates infrastructure and uses temporary identities only after approval. | 5.2.1,5.2.2 | GitHub Actions, IAM OIDC, STS, CodeBuild/CodePipeline/CodeCommit comparison, ECR Inspector | CI validation, provider lock, scan, plan, review | Intermediate / P0 / Offline first | D5-001,D2-003 |
| [D5-003 — Policy-as-code and drift management](cases/05-operational-excellence/D5-003-policy-as-code-and-drift-management/README.md) | Enterprise IT: Detect noncompliant and changed infrastructure before approving corrective work. | 5.1.2 | Config, CloudFormation Hooks, CDK aspects, SCP, GitHub Actions | terraform test, preconditions, postconditions, check blocks, drift plan | Advanced / P1 / Offline first | D5-001 |
| [D5-004 — Application release automation and rollback](cases/05-operational-excellence/D5-004-application-release-automation-and-rollback/README.md) | Retail: Deploy reviewed artifacts with canary/blue-green safety and rollback criteria. | 5.2.1,5.2.5 | GitHub Actions, CodeDeploy, CodePipeline, Lambda aliases, ECS, ALB | versioned inputs, image digest, release plans | Intermediate / P1 / Optional small lab | D5-002 |
| [D5-005 — Multi-account and multi-Region deployment factory](cases/05-operational-excellence/D5-005-multi-account-and-multi-region-deployment-factory/README.md) | Enterprise IT: Promote the same immutable artifact through isolated environments with delegated roles. | 5.1.4,5.2.3 | GitHub Actions, IAM, STS, S3, KMS, StackSets, CodePipeline | provider aliases, per-env state, modules, locking | Advanced / P2 / Design only initially | D2-001,D5-002 |
| [D5-006 — AI release evaluation and quality gates](cases/05-operational-excellence/D5-006-ai-release-evaluation-and-quality-gates/README.md) | Enterprise IT: Block AI release regressions using curated evaluation cases and human review. | 5.2.4 | Bedrock Evaluations, GitHub Actions, S3, CloudWatch | config inputs, test datasets, release gates | Advanced / P3 / Design only initially | D1-022,D5-004 |
| [D5-007 — Observability, alerting and SLOs](cases/05-operational-excellence/D5-007-observability-alerting-and-slos/README.md) | Manufacturing: Connect operational telemetry to actionable alerts and error budgets. | 5.3.1,5.3.4,5.3.7,5.4.1 | CloudWatch, X-Ray, ADOT, Application Signals, SNS, Service Quotas | alarm modules, dashboard JSON, log retention, variables | Intermediate / P1 / Optional small lab | D1-009,D5-001 |
| [D5-008 — Container platform observability](cases/05-operational-excellence/D5-008-container-platform-observability/README.md) | Retail: Detect service health, resource saturation and scaling issues in container workloads. | 5.3.2 | ECS/EKS Container Insights, ADOT, CloudWatch, Prometheus | agent/add-on config, alerts, dashboards | Advanced / P2 / Design only initially | D1-014,D5-007 |
| [D5-009 — Centralized multi-account operational log routing](cases/05-operational-excellence/D5-009-centralized-multi-account-operational-log-routing/README.md) | Enterprise IT: Archive workload logs centrally while separating operational access from security audit trails. | 5.3.3 | CloudWatch Logs subscriptions, Firehose, S3, KMS | cross-account policies, destinations, retention | Advanced / P2 / Design only initially | D2-008,D5-007 |
| [D5-010 — Model and agent observability](cases/05-operational-excellence/D5-010-model-and-agent-observability/README.md) | Manufacturing: Monitor latency, token usage, quality, drift and safety incidents in AI systems. | 5.3.5 | Bedrock, SageMaker AI Model Monitor, CloudWatch | metric alarms, dashboards, retention, thresholds | Advanced / P3 / Design only initially | D1-024,D5-007 |
| [D5-011 — Synthetic and real-user experience monitoring](cases/05-operational-excellence/D5-011-synthetic-and-real-user-experience-monitoring/README.md) | Retail: Detect customer-facing outages before support tickets and measure client performance. | 5.3.6 | CloudWatch Synthetics, RUM, CloudFront, ALB | canary variables, role policies, dashboards | Intermediate / P2 / Optional small lab | D1-019,D5-007 |
| [D5-012 — Controlled operational remediation and runbooks](cases/05-operational-excellence/D5-012-controlled-operational-remediation-and-runbooks/README.md) | Energy: Automate repeatable recovery and patch operations with limits and human approval. | 5.4.2,5.4.5 | EventBridge, Systems Manager Automation, Lambda, Step Functions | runbook definitions, retry limits, approval hooks | Advanced / P2 / Design only initially | D2-010,D5-007 |
| [D5-013 — Autoscaling and self-healing operations](cases/05-operational-excellence/D5-013-autoscaling-and-self-healing-operations/README.md) | Retail: Replace unhealthy capacity and balance predictive, scheduled and metric-driven scaling. | 5.4.3,5.4.4 | ASG, ECS service scaling, Lambda retry, CloudWatch | launch templates, scaling policy, health checks | Intermediate / P1 / Optional small lab | D1-009,D5-007 |

## X: Optional enterprise extensions

| ID / case | Fictional sector & business objective | SAP-C03 skills | Key technologies | Terraform engineering focus | Difficulty / priority / candidate lab | Prerequisites |
| --- | --- | --- | --- | --- | --- | --- |
| [X-001 — Connected industrial telemetry (extension)](cases/06-extensions/X-001-connected-industrial-telemetry-extension/README.md) | Manufacturing: Evaluate secure device telemetry integration as a portfolio extension outside the C03 listed IoT category. | - | IoT Core, Kinesis, S3, Lambda | device IAM and integration design | Advanced / P4 / Design only | D1-011 |
| [X-002 — Secure virtual desktops (extension)](cases/06-extensions/X-002-secure-virtual-desktops-extension/README.md) | Enterprise IT: Assess contractor desktop isolation and private access as an architecture extension. | - | WorkSpaces, AppStream, Directory Service | network and directory configuration | Advanced / P4 / Design only | D2-002 |
| [X-003 — Notifications and specialist media/AI services (extension)](cases/06-extensions/X-003-notifications-and-specialist-media-ai-services-extension/README.md) | Retail: Evaluate specialist communications, document recognition and media jobs as optional designs beyond the core blueprint. | - | SES, SNS, Textract, Rekognition, Transcribe, MediaConvert (scope check) | event integration, least privilege, cost controls | Intermediate / P4 / Design only initially | D1-010 |
| [X-004 — Cloud contact-center integration (extension)](cases/06-extensions/X-004-cloud-contact-center-integration-extension/README.md) | Enterprise IT: Evaluate contact-center workflow, abuse controls and service-event integration separately from the exam blueprint. | - | Amazon Connect, Lambda, CloudWatch, SNS, WAF where applicable | service integration, metrics, least-privilege design | Advanced / P4 / Design only | D1-010,D5-007 |

## Dependency-respecting study sequence

| Order | Case | Priority |
| --- | --- | --- |
| 1 | D1-001 | P0 |
| 2 | D2-001 | P0 |
| 3 | D2-003 | P0 |
| 4 | D3-007 | P0 |
| 5 | D5-001 | P0 |
| 6 | D5-002 | P0 |
| 7 | D1-002 | P1 |
| 8 | D1-003 | P1 |
| 9 | D1-004 | P1 |
| 10 | D1-006 | P1 |
| 11 | D1-009 | P1 |
| 12 | D1-010 | P1 |
| 13 | D1-011 | P1 |
| 14 | D1-012 | P1 |
| 15 | D1-017 | P1 |
| 16 | D1-019 | P1 |
| 17 | D1-025 | P1 |
| 18 | D1-030 | P1 |
| 19 | D1-032 | P1 |
| 20 | D2-002 | P1 |
| 21 | D2-004 | P1 |
| 22 | D1-005 | P1 |
| 23 | D1-036 | P1 |
| 24 | D2-005 | P1 |
| 25 | D2-006 | P1 |
| 26 | D2-008 | P1 |
| 27 | D2-010 | P1 |
| 28 | D2-013 | P1 |
| 29 | D3-001 | P1 |
| 30 | D3-002 | P1 |
| 31 | D3-004 | P1 |
| 32 | D3-005 | P1 |
| 33 | D3-008 | P1 |
| 34 | D3-009 | P1 |
| 35 | D4-001 | P1 |
| 36 | D4-009 | P1 |
| 37 | D5-003 | P1 |
| 38 | D2-009 | P1 |
| 39 | D5-004 | P1 |
| 40 | D1-014 | P1 |
| 41 | D5-007 | P1 |
| 42 | D5-013 | P1 |
| 43 | D1-007 | P2 |
| 44 | D1-008 | P2 |
| 45 | D1-013 | P2 |
| 46 | D1-015 | P2 |
| 47 | D1-016 | P2 |
| 48 | D1-018 | P2 |
| 49 | D1-020 | P2 |
| 50 | D1-026 | P2 |
| 51 | D1-028 | P2 |
| 52 | D1-029 | P2 |
| 53 | D1-031 | P2 |
| 54 | D1-033 | P2 |
| 55 | D1-035 | P2 |
| 56 | D2-011 | P2 |
| 57 | D2-012 | P2 |
| 58 | D1-021 | P2 |
| 59 | D1-022 | P2 |
| 60 | D3-010 | P2 |
| 61 | D3-011 | P2 |
| 62 | D4-002 | P2 |
| 63 | D4-003 | P2 |
| 64 | D4-004 | P2 |
| 65 | D4-005 | P2 |
| 66 | D4-007 | P2 |
| 67 | D3-006 | P2 |
| 68 | D4-008 | P2 |
| 69 | D5-005 | P2 |
| 70 | D5-008 | P2 |
| 71 | D5-009 | P2 |
| 72 | D5-011 | P2 |
| 73 | D5-012 | P2 |
| 74 | D1-023 | P3 |
| 75 | D1-024 | P3 |
| 76 | D1-027 | P3 |
| 77 | D1-034 | P3 |
| 78 | D2-007 | P3 |
| 79 | D3-003 | P3 |
| 80 | D4-006 | P3 |
| 81 | D4-010 | P3 |
| 82 | D4-011 | P3 |
| 83 | D5-006 | P3 |
| 84 | D5-010 | P3 |
| 85 | X-001 | P4 |
| 86 | X-002 | P4 |
| 87 | X-003 | P4 |
| 88 | X-004 | P4 |
