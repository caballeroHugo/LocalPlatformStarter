#!/usr/bin/env bash

set -euo pipefail

RELEASE_NAME="harbor"
NAMESPACE="harbor"
HELM_REPO_NAME="harbor"

if helm status "$RELEASE_NAME" -n "$NAMESPACE" | grep "STATUS: deployed" >/dev/null; then
  echo "Destroying Harbor release..."
  helm uninstall "$RELEASE_NAME" -n "$NAMESPACE" >/dev/null
  echo "Harbor release destroyed."
else
  echo "Harbor release is not installed. Skipping..."
fi

if helm repo list | grep -q "^${HELM_REPO_NAME}" >/dev/null; then
  echo "Harbor helm repository present. Destroying..."
  helm repo remove "$HELM_REPO_NAME" >/dev/null
  echo "Harbor helm repository destroyed."
else
  echo "Harbor helm repository not installed. Skipping..."
fi

if grep -q "harbor.local" /etc/hosts >/dev/null; then
  echo "harbor.local present in /etc/hosts. Destroying..."
  sudo sed -i '' '/harbor\.local/d' /etc/hosts >/dev/null
  echo "harbor.local destroyed from /etc/hosts."
else
  echo "harbor.local is not present in /etc/hosts. Skipping..."
fi

echo "Harbor successfully destroyed."
