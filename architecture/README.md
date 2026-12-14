# Logical architecture

```mermaid
flowchart LR
 A["Internet"] --> B["Load balancer"]
 B --> C["Private application"]
 C --> D["Private database"]
 E["Bastion"] --> C
 C --> F["NAT gateway"]
 C --> G["Service gateway"]
```
