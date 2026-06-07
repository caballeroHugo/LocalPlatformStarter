#!/usr/bin/env bash

set -euo pipefail

RELEASE_NAME="kube-prometheus-stack"
NAMESPACE="monitoring"
HELM_REPO_NAME="prometheus-community"

if helm status "$RELEASE_NAME" -n "$NAMESPACE" | grep "STATUS: deployed" >/dev/null; then
  echo "Destroying Prometheus release..."
  helm uninstall "$RELEASE_NAME" -n "$NAMESPACE" >/dev/null
  echo "Prometheus release destroyed."
else
  echo "Prometheus release is not installed. Skipping..."
fi

if helm repo list | grep -q "^${HELM_REPO_NAME}" >/dev/null; then
  echo "Prometheus Community Helm repository present. Destroying..."
  helm repo remove "$HELM_REPO_NAME" >/dev/null
  echo "Prometheus Community Helm repository destroyed."
else
  echo "Prometheus Community Helm repository not installed. Skipping..."
fi

if grep -q "prometheus.local" /etc/hosts >/dev/null; then
  echo "prometheus.local present in /etc/hosts. Destroying..."
  sudo sed -i '' '/prometheus\.local/d' /etc/hosts >/dev/null
  echo "prometheus.local destroyed from /etc/hosts."
else
  echo "prometheus.local is not present in /etc/hosts. Skipping..."
fi

if grep -q "alertmanager.local" /etc/hosts >/dev/null; then
  echo "alertmanager.local present in /etc/hosts. Destroying..."
  sudo sed -i '' '/alertmanager\.local/d' /etc/hosts >/dev/null
  echo "alertmanager.local destroyed from /etc/hosts."
else
  echo "alertmanager.local is not present in /etc/hosts. Skipping..."
fi

if grep -q "grafana.local" /etc/hosts >/dev/null; then
  echo "grafana.local present in /etc/hosts. Destroying..."
  sudo sed -i '' '/grafana\.local/d' /etc/hosts >/dev/null
  echo "grafana.local destroyed from /etc/hosts."
else
  echo "grafana.local is not present in /etc/hosts. Skipping..."
fi

echo "Prometheus successfully destroyed."