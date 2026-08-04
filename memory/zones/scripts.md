---
id: zone-scripts
type: zone
summary: Management and deployment scripts for the multi-agent system
zone: scripts
tags: [scripts, deployment, management]
created: 2026-08-01
status: active
importance: 7
strength: 1
last_accessed: 2026-08-01
links:
  - relates_to [[zone-manifests]]
  - relates_to [[zone-agents]]
---

## Summary

Shell scripts for managing the multi-agent system:
- build-images.sh: Builds Docker images for agents
- install-k3s.sh: Installs k3s Kubernetes
- manager.sh: Management CLI (status/start/stop/connect/deploy)
