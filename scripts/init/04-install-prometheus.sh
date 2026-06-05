#!/usr/bin/env bash

set -euo pipefail

RELEASE_NAME="prometheus"
NAMESPACE="monitoring"
HELM_REPO_NAME="prometheus-community"
HELM_REPO_URL="https://prometheus-community.github.io/helm-charts"
VALUES_FILE="k3d/prometheus/helm/values.yaml"
HOST_ENTRY="127.0.0.1 prometheus.local"

if helm repo list | grep -q "^${HELM_REPO_NAME}" >/dev/null; then
  echo "Prometheus Community Helm repository already present. Skipping..."
else
  echo "Adding Prometheus Community Helm repository..."
  helm repo add "$HELM_REPO_NAME" "$HELM_REPO_URL" >/dev/null
  echo "Prometheus Community Helm repository added."
fi

echo "Updating Helm repositories..."
helm repo update "$HELM_REPO_NAME" >/dev/null

echo "Installing or upgrading Prometheus release..."
helm upgrade --install "$RELEASE_NAME" "$HELM_REPO_NAME/prometheus" \
  --namespace "$NAMESPACE" \
  --create-namespace \
  -f "$VALUES_FILE" \
  >/dev/null

echo "Prometheus release installed or updated."

if grep -q "prometheus.local" /etc/hosts >/dev/null; then
  echo "prometheus.local already present in /etc/hosts. Skipping..."
else
  echo "Adding prometheus.local to /etc/hosts..."
  echo "$HOST_ENTRY" | sudo tee -a /etc/hosts >/dev/null
  echo "prometheus.local added to /etc/hosts."
fi