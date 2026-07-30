#!/bin/bash
# Install k3s (lightweight Kubernetes)
set -euo pipefail

echo "Installing k3s..."

# Install k3s with configuration
curl -sfL https://get.k3s.io | INSTALL_K3S_EXEC="server --write-kubeconfig-mode 644 --disable traefik" sh -

# Wait for node to be ready
echo "Waiting for node to be ready..."
sudo k3s kubectl wait --for=condition=Ready node --all --timeout=120s

# Copy kubeconfig for user access
mkdir -p ~/.kube
sudo k3s kubectl config view --raw > ~/.kube/config
chmod 600 ~/.kube/config

echo "k3s installed successfully!"
echo "Kubeconfig: ~/.kube/config"
kubectl get nodes
