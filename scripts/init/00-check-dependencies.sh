#!/usr/bin/env bash

set -euo pipefail

has_binary() {
  command -v "$binary" >/dev/null 2>&1
}

install_k3d() {
  echo "Installing K3D..."
  if has_binary wget; then
    wget https://raw.githubusercontent.com/k3d-io/k3d/main/install.sh | bash
  fi
  echo "K3D installed"
}

ensure_binary() {
  local binary="$1"
  local installer="$2"

  if has_binary "$binary"; then
    echo "$binary is already installed."
  else
    echo "$binary is not installed."
    "$installer"
  fi
}

ensure_binary "k3d" install_k3d
