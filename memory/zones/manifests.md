---
id: zone-manifests
type: zone
summary: Kubernetes manifests for agent deployments and services
zone: manifests
tags: [kubernetes, k3s, deployment, service]
created: 2026-08-01
status: active
importance: 7
strength: 1
last_accessed: 2026-08-01
links:
  - relates_to [[zone-scripts]]
  - relates_to [[zone-agents]]
---

## Summary

Kubernetes manifests for deploying OpenCode agents on k3s:
- Deployments for coder, reviewer, researcher agents
- Services for HTTP (port 4096) and SSH (port 2222)
- NodePort/LoadBalancer services for external access
