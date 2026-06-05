#!/usr/bin/env bash

set -euo pipefail

TARGET_CONTEXT="k3d-local-cluster"
NAMESPACE="monitoring"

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

if kubectl get namespace "$NAMESPACE" >/dev/null 2>&1; then
  echo "Namespace '$NAMESPACE' already created. Skipping..."
else
  echo "Creating namespace '$NAMESPACE'..."
  kubectl create namespace "$NAMESPACE" >/dev/null
  echo "Namespace '$NAMESPACE' created."
fi