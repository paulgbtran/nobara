#!/bin/bash
# BASIC APP INSTALL

# Perform updates before setting up new packages.
sudo nobara-sync cli

# Remove Debian's preinstalled bloatware
sudo dnf remove $(cat bloat.list)
sudo dnf autoremove
sudo dnf clean all

# Install packages from Debian repositories
sudo dnf install $(cat packages.list)

# Install fonts to system
sudo cp ./fonts/* /usr/share/fonts/
echo "Fonts installed to /usr/share/fonts/"

# Is this even necessary?
# sudo dpkg-reconfigure console-setup
