#!/usr/bin/env bash

set -euo pipefail

RELEASE_NAME="grafana"
NAMESPACE="monitoring"
HELM_REPO_NAME="grafana-community"

if helm status "$RELEASE_NAME" -n "$NAMESPACE" | grep "STATUS: deployed" >/dev/null; then
  echo "Destroying Grafana release..."
  helm uninstall "$RELEASE_NAME" -n "$NAMESPACE" >/dev/null
  echo "Grafana release destroyed."
else
  echo "Grafana release is not installed. Skipping..."
fi

if helm repo list | grep -q "^${HELM_REPO_NAME}" >/dev/null; then
  echo "Grafana Community Helm repository present. Destroying..."
  helm repo remove "$HELM_REPO_NAME" >/dev/null
  echo "Grafana Community Helm repository destroyed."
else
  echo "Grafana Community Helm repository not installed. Skipping..."
fi

if grep -q "grafana.local" /etc/hosts >/dev/null; then
  echo "grafana.local present in /etc/hosts. Destroying..."
  sudo sed -i '' '/grafana\.local/d' /etc/hosts >/dev/null
  echo "grafana.local destroyed from /etc/hosts."
else
  echo "grafana.local is not present in /etc/hosts. Skipping..."
fi

echo "Grafana successfully destroyed."