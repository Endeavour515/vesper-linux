#!/usr/bin/env bash
set -euo pipefail

: "${NVIDIA_LOCAL_REPO_URL:?Set NVIDIA_LOCAL_REPO_URL to the 615 nvidia-driver-local-repo RPM URL}"

echo "Installing kernel development headers..."
dnf install -y kernel-devel-matched kernel-headers

echo "Installing NVIDIA 615 local repository RPM..."
dnf install -y "${NVIDIA_LOCAL_REPO_URL}"

echo "Installing NVIDIA open kernel modules (nvidia-open)..."
dnf install -y nvidia-open nvidia-driver kmod-nvidia-open-dkms

# Optional variants from the NVIDIA Fedora guide (uncomment if needed):
# Compute-only: dnf install -y nvidia-driver-cuda kmod-nvidia-open-dkms
# Desktop-only (no compute): dnf install -y nvidia-driver kmod-nvidia-open-dkms
