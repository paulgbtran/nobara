#!/bin/bash
repo_file="$(mktemp)"
curl -fsSL https://pkg.cloudflareclient.com/cloudflare-warp-ascii.repo --output "$repo_file" \
    && sudo install -m 0644 "$repo_file" /etc/yum.repos.d/cloudflare-warp.repo
rm -f "$repo_file"

sudo dnf install cloudflare-warp -y