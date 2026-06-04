#!/usr/bin/env bash

set -euo pipefail

if kubectl get namespace | grep "monitoring" >/dev/null; then
  echo "Monitoring namespace already created. Skipping..."
else
  echo "Creating monitoring namespace..."
  kubectl create namespace monitoring >/dev/null
  echo "Monitoring namespace created."
fi
