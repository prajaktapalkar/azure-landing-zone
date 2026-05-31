# Azure Landing Zone — Enterprise Foundation Template

## What it is
A production-grade Azure Landing Zone implementing the Microsoft Cloud
Adoption Framework. Provides the governance, networking, and security
foundation for enterprise cloud adoption.

## Architecture
Management Groups (3-tier) → Hub-Spoke VNets → Azure Policy guardrails
→ RBAC assignments → Defender for Cloud baseline

## What is deployed
| Component | Resource | Purpose |
|---|---|---|
| Governance | 3 Management Groups | Subscription organisation |
| Networking | Hub VNet (10.0.0.0/16) | Central traffic inspection |
| Networking | 2 Spoke VNets | Workload isolation |
| Networking | 4 VNet Peerings | Hub-spoke connectivity |
| Governance | 3 Azure Policies | Compliance guardrails |
| Security | Defender for Cloud | Security posture baseline |
| IaC | Bicep templates | Repeatable deployments |

## Policies enforced
- Require Project tag on all resources (FinOps cost allocation)
- Restrict deployments to approved regions (GDPR data residency)
- Audit storage accounts not using HTTPS (data in transit security)

## Technologies
| Service | Purpose | Cost |
|---|---|---|
| Azure Management Groups | Governance hierarchy | $0 |
| Azure Virtual Networks | Hub-spoke topology | $0 |
| Azure Policy | Compliance guardrails | $0 |
| Microsoft Defender for Cloud | Security baseline | $0 (free tier) |
| Azure Bicep | Infrastructure as Code | $0 |

## Total cost: $0

## Setup
1. az login
2. az bicep install
3. az group create --name alz-networking-rg --location eastus
4. az deployment sub create --template-file bicep/main.bicep --location eastus
5. Follow policy assignments in policies/policy-assignments.json

## Resume bullets
- Architected production-grade Azure Landing Zone using Bicep IaC
  implementing hub-spoke networking, 3-tier Management Group hierarchy,
  and Azure Policy guardrails aligned to Microsoft Cloud Adoption Framework
- Enforced 3 compliance policies at subscription scope covering FinOps
  cost allocation, GDPR data residency, and data-in-transit encryption
- Delivered repeatable cloud onboarding blueprint reducing environment
  provisioning from days to under 20 minutes for new workload teams