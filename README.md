# OCI Secure Landing Zone

**Technology stack:** OCI · VCN · NSG · Bastion

![OCI](https://img.shields.io/badge/OCI-334155?style=flat-square) ![VCN](https://img.shields.io/badge/VCN-334155?style=flat-square) ![NSG](https://img.shields.io/badge/NSG-334155?style=flat-square) ![Bastion](https://img.shields.io/badge/Bastion-334155?style=flat-square)

## Architecture

```mermaid
flowchart LR
 A["Internet"] --> B["Load balancer"]
 B --> C["Private application"]
 C --> D["Private database"]
 E["Bastion"] --> C
 C --> F["NAT gateway"]
 C --> G["Service gateway"]
```

## Implementation
- Configure VCN and three subnets.
- Configure Internet, NAT and Service gateways and route tables.
- Apply tier-specific NSGs.
- Configure Bastion and load balancer.
- Validate private SSH and outbound DNS/HTTPS.

## Results
- Private SSH and HTTP/2 200 outbound access documented.
- Final migrated backend pending.

## Documentation
- [docs/implementation.md](docs/implementation.md)
- [docs/validation.md](docs/validation.md)
- [docs/troubleshooting.md](docs/troubleshooting.md)
- [docs/security.md](docs/security.md)
- [examples/README.md](examples/README.md)
- [architecture/README.md](architecture/README.md)

Original enterprise files are not distributed. Examples are illustrative.
