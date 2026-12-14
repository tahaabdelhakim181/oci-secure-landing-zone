# Illustrative traffic policy

Logical policy summary, not an original configuration export.

```text
Internet → load balancer: TCP 80/443
Load balancer → app: TCP 80
App → database: TCP 5432
Bastion → authorized target: TCP 22
```
