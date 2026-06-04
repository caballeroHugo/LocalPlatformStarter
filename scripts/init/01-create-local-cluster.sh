#!/usr/bin/env bash

set -euo pipefail

if k3d cluster list | grep "local-cluster" >/dev/null; then
  echo "Local cluster already created, skipping..."
else
  echo "Creating local cluster..."
  k3d cluster create local-cluster -p "8080:80@loadbalancer" -p "8443:443@loadbalancer" >/dev/null
  echo "Local cluster created."
fi
