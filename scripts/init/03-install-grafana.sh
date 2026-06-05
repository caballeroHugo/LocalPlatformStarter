#!/usr/bin/env bash

set -euo pipefail

RELEASE_NAME="grafana"
NAMESPACE="monitoring"
HELM_REPO_NAME="grafana-community"
HELM_REPO_URL="https://grafana-community.github.io/helm-charts"
VALUES_FILE="k3d/grafana/helm/values.yaml"
HOST_ENTRY="127.0.0.1 grafana.local"

if helm repo list | grep -q "^${HELM_REPO_NAME}"; then
  echo "Grafana Community Helm repository already present. Skipping..."
else
  echo "Adding Grafana Community Helm repository..."
  helm repo add "$HELM_REPO_NAME" "$HELM_REPO_URL" >/dev/null
  echo "Grafana Community Helm repository added."
fi

echo "Updating Helm repositories..."
helm repo update "$HELM_REPO_NAME" >/dev/null

echo "Installing or upgrading Grafan release..."
helm upgrade --install "$RELEASE_NAME" "$HELM_REPO_NAME/grafana" \
  --namespace "$NAMESPACE" \
  --create-namespace \
  -f "$VALUES_FILE" \
  >/dev/null

echo "Grafana release installed or updated."

if grep -q "grafana.local" /etc/hosts; then
  echo "grafana.local already present in /etc/hosts. Skipping..."
else
  echo "Adding grafana.local to /etc/hosts..."
  echo "$HOST_ENTRY" | sudo tee -a /etc/hosts >/dev/null
  echo "grafana.local added to /etc/hosts."
fi

echo "Getting Grafana admin password..."
GRAFANA_PASSWORD=$(kubectl get secret --namespace monitoring grafana -o jsonpath="{.data.admin-password}" | base64 --decode)
echo "Grafana admin password is : $GRAFANA_PASSWORD"