# CRITICAL: opencode-k3s-lab (L0, always loaded)

- Stack: Kubernetes (k3s) + Docker + OpenCode
- Purpose: Multi-agent system with isolated agent containers
- Agents: coder, reviewer, researcher (each with specialized system prompts)
- Memory: lastmemory skill for persistent memory across sessions
- Local registry: localhost:5000 for Docker images
- SSH access: Each agent has SSH with password auth enabled
- Ports: Agent UI on 4096, SSH on 32222-32224
