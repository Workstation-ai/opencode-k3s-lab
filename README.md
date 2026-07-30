# OpenCode Multi-Agent Lab (k3s/Kubernetes)

Multiple specialized agents running as containers orchestrated by k3s (lightweight Kubernetes).

## Architecture

```
┌─────────────────────────────────────────────────────────┐
│                   k3s Kubernetes                        │
│                                                         │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐     │
│  │  Pod:       │  │  Pod:       │  │  Pod:       │     │
│  │  coder      │  │  reviewer   │  │  researcher  │     │
│  │  :4096 API  │  │  :4096 API  │  │  :4096 API   │     │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘     │
│         │                │                │              │
│  ┌──────▼──────┐  ┌──────▼──────┐  ┌──────▼──────┐     │
│  │  Service    │  │  Service    │  │  Service    │     │
│  │  coder      │  │  reviewer   │  │  researcher  │     │
│  │  ClusterIP  │  │  ClusterIP  │  │  ClusterIP   │     │
│  └─────────────┘  └─────────────┘  └─────────────┘     │
└─────────────────────────────────────────────────────────┘
```

## Quick Start

```bash
# 1. Install k3s
./scripts/install-k3s.sh

# 2. Build agent images
./scripts/build-images.sh

# 3. Deploy all agents
./scripts/manager.sh deploy

# 4. Check status
./scripts/manager.sh status

# 5. Connect to an agent
./scripts/manager.sh connect coder
```

## Commands

| Command | Description |
|---------|-------------|
| `./scripts/install-k3s.sh` | Install k3s |
| `./scripts/build-images.sh` | Build agent images |
| `./scripts/manager.sh status` | Show all agents |
| `./scripts/manager.sh deploy` | Deploy all agents |
| `./scripts/manager.sh start <agent>` | Start an agent |
| `./scripts/manager.sh stop <agent>` | Stop an agent |
| `./scripts/manager.sh stop-all` | Stop all agents |
| `./scripts/manager.sh connect <agent>` | SSH into agent |
| `./scripts/manager.sh logs <agent>` | Show agent logs |

## Adding a New Agent

1. Create directory: `mkdir agents/myagent`
2. Create `agents/myagent/AGENT.md` with the system prompt
3. Create `manifests/agent-myagent.yaml` based on existing ones
4. Deploy: `kubectl apply -f manifests/agent-myagent.yaml`

## Requirements

- Linux with Docker
- k3s (`curl -sfL https://get.k3s.io | sh -`)
- kubectl configured
