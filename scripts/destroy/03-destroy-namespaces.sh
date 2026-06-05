#!/usr/bin/env bash

set -euo pipefail

if kubectl get namespace | grep "monitoring" >/dev/null; then
  echo "Monitoring namespace present. Destroying..."
  kubectl delete namespace monitoring >/dev/null
  echo "Monitoring namespace destroyed."
else
  echo "Monitoring namespace absent. Skipping..."
fi
