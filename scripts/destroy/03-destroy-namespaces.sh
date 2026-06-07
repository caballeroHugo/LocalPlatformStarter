#!/usr/bin/env bash

set -euo pipefail

if kubectl get namespace | grep "monitoring" >/dev/null; then
  echo "Monitoring namespace present. Destroying..."
  kubectl delete namespace monitoring >/dev/null
  echo "Monitoring namespace destroyed."
else
  echo "Monitoring namespace absent. Skipping..."
fi

if kubectl get namespace | grep "harbor" >/dev/null; then
  echo "Harbor namespace present. Destroying..."
  kubectl delete namespace harbor >/dev/null
  echo "Harbor namespace destroyed."
else
  echo "Harbor namespace absent. Skipping..."
fi
