#!/bin/bash
# Local access script for OpenCode agents

NODE_IP="172.31.30.58"

echo "=== OpenCode Multi-Agent Local Access ==="
echo ""
echo "1. SSH Tunnel (run in separate terminal):"
echo "   ssh -L 32222:localhost:32222 -L 32223:localhost:32223 -L 32224:localhost:32224 -L 9090:localhost:9090 bux@${NODE_IP}"
echo ""
echo "2. Then connect to agents:"
echo "   sshpass -p 'coder123' ssh -p 32222 coder@localhost"
echo "   sshpass -p 'reviewer123' ssh -p 32223 reviewer@localhost"
echo "   sshpass -p 'researcher123' ssh -p 32224 researcher@localhost"
echo ""
echo "3. Web UI:"
echo "   kubectl port-forward svc/agent-coder 9090:4096"
echo "   Open http://localhost:9090"
