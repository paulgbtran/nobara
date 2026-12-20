#!/bin/bash

# Check virtualization support
if ! grep -Eq '(vmx|svm)' /proc/cpuinfo; then
    echo "Your CPU does not support virtualization. Exiting."
    exit 1
fi

sudo dnf install @virtualization
sudo systemctl enable --now libvirtd
sudo usermod -aG libvirt,kvm "$USER"

virsh net-list --all
sudo virsh net-start default
sudo virsh net-autostart default


