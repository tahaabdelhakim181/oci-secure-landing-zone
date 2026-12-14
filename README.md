# OCI Secure Landing Zone

## Project overview
Target cloud infrastructure for VMware migration.

Separate public entry points from private application and database workloads.

## Logical architecture

```mermaid
flowchart LR
  Internet --> LoadBalancer --> AppPrivate --> DBPrivate
  Bastion --> AppPrivate
  AppPrivate --> NAT
  AppPrivate --> ServiceGateway
```

*Reconstructed logical diagram based on the project report; not a physical network inventory.*

## Implementation
A VCN with three subnets, Internet/NAT/Service gateways, route tables, NSGs, Bastion, Load Balancer and Object Storage was configured. Intended traffic: public web 80/443 to load balancer, backend 80, application to PostgreSQL 5432, and controlled SSH 22 via Bastion.

## Troubleshooting and limitations
Incorrect NSG port placement was corrected. Managed SSH plugin constraints led to Bastion port forwarding; allowlist and key mismatches were resolved.

## Results and project status
Network configuration, private SSH and outbound DNS/HTTPS were validated using a test instance. Final migrated application backend and database deployment were not completed.

## Documentation scope
This portfolio summarizes project work from technical reports. Original enterprise configurations, source files and environment access are unavailable for publication. No proprietary materials or personal identifiers are included. Reconstructed diagrams are illustrative.
