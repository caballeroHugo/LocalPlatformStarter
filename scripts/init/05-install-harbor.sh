#!/usr/bin/env bash

set -euo pipefail

RELEASE_NAME="harbor"
NAMESPACE="harbor"
HELM_REPO_NAME="harbor"
HELM_REPO_URL="https://helm.goharbor.io"
VALUES_FILE="k3d/harbor/helm/values.yaml"
HOST_ENTRY="127.0.0.1 harbor.local"
CHART_VERSION="1.19.1"

if helm repo list | grep -q "^${HELM_REPO_NAME}" >/dev/null; then
  echo "Harbor helm repository already present. Skipping..."
else
  echo "Adding Harbor helm repository..."
  helm repo add "$HELM_REPO_NAME" "$HELM_REPO_URL" >/dev/null
  echo "Harbor helm repository added."
fi

echo "Updating Helm repositories..."
helm repo update "$HELM_REPO_NAME" >/dev/null

echo "Installing or upgrading Harbor release..."
helm upgrade --install "$RELEASE_NAME" "$HELM_REPO_NAME/harbor" \
  --version "$CHART_VERSION" \
  --namespace "$NAMESPACE" \
  --create-namespace \
  -f "$VALUES_FILE" \
  >/dev/null

echo "Harbor release installed or updated."

if grep -q "harbor.local" /etc/hosts >/dev/null; then
  echo "harbor.local already present in /etc/hosts. Skipping..."
else
  echo "Adding harbor.local to /etc/hosts..."
  echo "$HOST_ENTRY" | sudo tee -a /etc/hosts >/dev/null
  echo "harbor.local added to /etc/hosts."
fi