#!/usr/bin/env bash

set -euo pipefail

NAMESPACE="monitoring"

if kubectl get namespace "$NAMESPACE" >/dev/null 2>&1; then
  echo "Namespace '$NAMESPACE' already created. Skipping..."
else
  echo "Creating namespace '$NAMESPACE'..."
  kubectl create namespace "$NAMESPACE" >/dev/null
  echo "Namespace '$NAMESPACE' created."
fi