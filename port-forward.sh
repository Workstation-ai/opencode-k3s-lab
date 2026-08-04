#!/bin/bash
# Direct port-forward to all agents

echo "Starting port-forward to all agents..."
echo "Press Ctrl+C to stop"

# Forward all agent services
kubectl port-forward svc/agent-coder 9091:4096 &
kubectl port-forward svc/agent-reviewer 9092:4096 &
kubectl port-forward svc/agent-researcher 9093:4096 &

echo ""
echo "Web UIs available at:"
echo "  Coder:      http://localhost:9091"
echo "  Reviewer:   http://localhost:9092"
echo "  Researcher: http://localhost:9093"
echo ""
echo "SSH access (run in another terminal):"
echo "  sshpass -p 'coder123' ssh -p 32222 coder@localhost"
echo ""

# Wait for all background processes
wait
