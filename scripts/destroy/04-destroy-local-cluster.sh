#!/usr/bin/env bash

set -euo pipefail

if k3d cluster list | grep "local-cluster" >/dev/null; then
  echo "Local cluster present. Destroying..."
  k3d cluster delete local-cluster >/dev/null
  echo "Local cluster destroyed."
else
  echo "Local cluster not present. Skipping..."
fi
