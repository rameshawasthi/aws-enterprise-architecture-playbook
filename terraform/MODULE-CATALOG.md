# Reusable module catalog

VPC module prepared in Foundation Sprint 01; all other modules are scaffolds only.

| Module | Boundary | Status |
| --- | --- | --- |
| vpc | IPv4 VPC, two-AZ subnet tiers, explicit routes, SGs; NACL/logging extensions deferred | Code Prepared; CLI validation pending |
| transit-network | TGW/Cloud WAN, attachments, route tables, RAM boundaries | Planned |
| hybrid-dns | Route 53 Resolver endpoints/rules and private hosted zone association | Planned |
| private-connectivity | Endpoints and endpoint-service policies | Planned |
| identity-role | Least-privilege IAM role and trust policies | Planned |
| gitlab-oidc | Per-project OIDC role trust contract | Planned |
| kms-key | KMS policy, aliases, rotation and deletion protection | Planned |
| s3-secure | Public access block, ownership, encryption, versioning | Planned |
| ec2-asg | Launch templates, ASG, health checks | Planned |
| load-balancer | ALB/NLB, TLS and target groups | Planned |
| ecs-service | ECS/Fargate, ECR digest, scaling and task IAM | Planned |
| eks-platform | Cluster, capacity, Pod Identity and private access | Planned |
| lambda-function | Lambda, scoped role, logging and concurrency | Planned |
| messaging | SQS/SNS/EventBridge, DLQs | Planned |
| step-workflow | Step Functions orchestration and error handling | Planned |
| database | Database network and protection contracts | Planned |
| backup-policy | Backup plans and restore policy | Planned |
| observability | Log retention, alarms, dashboards | Planned |
| budget-controls | Tag contracts and budget alerts | Planned |
| data-lake | S3/Glue/Lake Formation governance | Planned |

GitHub Actions is the primary CI/CD direction. The existing gitlab-oidc module is a comparison scaffold; no OIDC infrastructure is implemented. A separate GitHub OIDC design will be reviewed in D5-002.
