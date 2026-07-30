#!/bin/bash
# k3s Agent Manager
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MANIFESTS="${SCRIPT_DIR}/../manifests"

show_help() {
  cat << EOF
k3s Agent Manager

Usage: $0 <command> [args]

Commands:
  status              Show all running agents
  start <agent>       Start an agent
  stop <agent>        Stop an agent
  stop-all            Stop all agents
  connect <agent>     SSH into an agent
  build               Build agent Docker images
  deploy              Deploy all agents to k3s
  logs <agent>        Show agent logs

Examples:
  $0 status
  $0 start coder
  $0 connect coder
  $0 stop-all
EOF
}

show_status() {
  echo "k3s Agent Status"
  echo "═══════════════════════════════════════════════════════════"
  kubectl get pods -l app=opencode-agent -o wide 2>/dev/null || echo "No agents found"
  echo ""
  kubectl get services -l app=opencode-agent 2>/dev/null || echo "No services found"
}

start_agent() {
  local agent=$1
  kubectl apply -f "${MANIFESTS}/agent-${agent}.yaml"
  echo "Agent ${agent} starting..."
  kubectl wait --for=condition=Ready pod -l agent=${agent} --timeout=120s
  echo "Agent ${agent} ready!"
}

stop_agent() {
  local agent=$1
  kubectl delete -f "${MANIFESTS}/agent-${agent}.yaml" --ignore-not-found
  echo "Agent ${agent} stopped"
}

stop_all() {
  kubectl delete -f "${MANIFESTS}/" --ignore-not-found
  echo "All agents stopped"
}

connect_agent() {
  local agent=$1
  local pod=$(kubectl get pod -l agent=${agent} -o jsonpath='{.items[0].metadata.name}' 2>/dev/null)
  
  if [[ -z "${pod}" ]]; then
    echo "Agent ${agent} not found. Start it first with: $0 start ${agent}"
    return 1
  fi
  
  echo "Connecting to agent ${agent} (pod: ${pod})..."
  kubectl exec -it "${pod}" -- bash
}

show_logs() {
  local agent=$1
  local pod=$(kubectl get pod -l agent=${agent} -o jsonpath='{.items[0].metadata.name}' 2>/dev/null)
  kubectl logs "${pod}" --tail=50
}

build() {
  "${SCRIPT_DIR}/build-images.sh"
}

deploy() {
  kubectl apply -f "${MANIFESTS}/"
  echo "Waiting for all agents to be ready..."
  kubectl wait --for=condition=Ready pod -l app=opencode-agent --timeout=300s
  echo "All agents deployed!"
  show_status
}

case "${1:-help}" in
  status)
    show_status
    ;;
  start)
    start_agent "${2:?Agent name required}"
    ;;
  stop)
    stop_agent "${2:?Agent name required}"
    ;;
  stop-all)
    stop_all
    ;;
  connect)
    connect_agent "${2:?Agent name required}"
    ;;
  logs)
    show_logs "${2:?Agent name required}"
    ;;
  build)
    build
    ;;
  deploy)
    deploy
    ;;
  help|--help|-h)
    show_help
    ;;
  *)
    echo "Unknown command: $1"
    show_help
    exit 1
    ;;
esac
