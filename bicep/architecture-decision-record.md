# Architecture Decision Record — Azure Landing Zone

## Decision: Hub-Spoke Network Topology
**Status:** Accepted
**Date:** May 2026

### Context
Enterprise clients need a network foundation that enforces security,
enables workload isolation, and scales to hundreds of subscriptions.

### Decision
Implement hub-spoke topology with:
- Hub VNet (10.0.0.0/16) for shared services and inspection
- Spoke VNets (10.1.x, 10.2.x) for workload isolation
- VNet peering for connectivity with controlled routing

### Consequences
- All traffic routes through hub for centralised inspection
- Workloads in spokes are isolated from each other
- New workloads get their own spoke — no blast radius overlap

## Decision: Azure Policy for Governance
**Status:** Accepted

### Context
Manual compliance checks don't scale. Policies enforce rules automatically.

### Decision
Three mandatory policies at subscription scope:
1. Required tags — enables cost allocation and FinOps reporting
2. Allowed locations — enforces data residency for GDPR compliance
3. HTTPS-only storage — ensures data in transit is encrypted

### Consequences
- Non-compliant resources flagged automatically
- New deployments blocked if they violate policies
- Audit trail maintained for compliance reporting