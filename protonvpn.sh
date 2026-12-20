#!/usr/bin/env bash
set -euo pipefail

# 1. Pull version from os-release, with RPM's %fedora macro as a backup
VER="$(. /etc/os-release && echo "${VERSION_ID%%.*}")"
if [[ -z "${VER}" ]]; then
  VER="$(rpm -E %fedora 2>/dev/null || true)"
fi

if [[ -z "${VER}" || "${VER}" == "%fedora" ]]; then
  echo "Could not determine Fedora base version." >&2
  exit 1
fi

RPM_NAME="protonvpn-stable-release-1.0.5-1.noarch.rpm"
URL="https://repo.protonvpn.com/fedora-${VER}-stable/protonvpn-stable-release/${RPM_NAME}"

echo "Using Fedora base version: ${VER}"
wget -O "${RPM_NAME}" "${URL}"

sudo dnf install -y "./${RPM_NAME}"
sudo dnf check-update --refresh || true
sudo dnf install -y proton-vpn-gnome-desktop