#!/bin/bash
# Create agent Docker images for k3s
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENTS_DIR="${SCRIPT_DIR}/../agents"

echo "Building agent images..."

# Build base image
cat > /tmp/agent-base.Dockerfile << 'EOF'
FROM node:20-slim

RUN apt-get update && apt-get install -y \
    curl git jq socat \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://opencode.ai/install | bash
ENV PATH="/root/.opencode/bin:${PATH}"

WORKDIR /workspace
CMD ["opencode", "serve", "--hostname", "0.0.0.0", "--port", "4096"]
EOF

sudo docker build -t opencode-agent-base:latest -f /tmp/agent-base.Dockerfile /tmp

# Build agent-specific images
for agent_dir in "${AGENTS_DIR}"/*/; do
  agent=$(basename "${agent_dir}")
  echo "Building image for ${agent}..."
  
  cat > "/tmp/agent-${agent}.Dockerfile" << EOF
FROM opencode-agent-base:latest

COPY ${agent}/AGENT.md /root/.config/opencode/agents/
EOF
  
  sudo docker build -t "opencode-agent-${agent}:latest" -f "/tmp/agent-${agent}.Dockerfile" "${agent_dir}"
done

echo "Agent images built!"
sudo docker images | grep opencode-agent
