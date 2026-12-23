# D1-010 — Reliable asynchronous order processing

**Status:** Planned | **Difficulty:** Intermediate | **Priority:** P1
**Fictional sector:** Retail; not a real customer deployment.

## Proposed business objective
Buffer bursts and make fulfilment retries idempotent without duplicating shipments.

- SAP-C03 skills: 1.1.1
- Candidate technologies: SQS Standard/FIFO, SNS, EventBridge, Lambda, DynamoDB, DLQ
- Terraform focus: resource dependencies, policy documents, queue modules
- Prerequisites: D1-001
- Implementation: Level 1 first; Level 2 candidate: Optional small lab; Level 3 production reference only.
- Deployment approval: Not granted.

Expand using [case study template](../../../templates/CASE-STUDY.md) after approval. Verify features, costs, quotas, alternatives and provider support during design. No implementation evidence yet.
