#!/usr/bin/env bash

set -euo pipefail

TARGET_CONTEXT="k3d-local-cluster"

if k3d cluster list | grep "local-cluster" >/dev/null; then
  echo "Local cluster already created, skipping..."
else
  echo "Creating local cluster..."
  k3d cluster create local-cluster -p "8080:80@loadbalancer" -p "8443:443@loadbalancer" >/dev/null
  echo "Local cluster created."
fi

CURRENT_CONTEXT=$(kubectl config current-context)

if [ "$CURRENT_CONTEXT" != "$TARGET_CONTEXT" ]; then
  echo "Current context is '$CURRENT_CONTEXT'. Switching to '$TARGET_CONTEXT'..."

  if kubectl config get-contexts -o name | grep -qx "$TARGET_CONTEXT"; then
    kubectl config use-context "$TARGET_CONTEXT" >/dev/null
    echo "Switched to context '$TARGET_CONTEXT'."
  else
    echo "Error: Kubernetes context '$TARGET_CONTEXT' does not exist."
    echo "Available contexts:"
    kubectl config get-contexts -o name
    exit 1
  fi
else
  echo "Already using context '$TARGET_CONTEXT'."
fi
