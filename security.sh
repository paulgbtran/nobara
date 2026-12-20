#!/bin/bash

# Installs ClamAV
sudo dnf install clamav clamav-freshclam clamd

# Initialize Freshclam
sudo systemctl stop clamav-freshclam
sudo freshclam --stdout

# Copy config files
cp clamav/scan.conf /etc/clamd.d/
cp clamav/virus-event.bash /etc/clamd.d/

# Hooks up ClamAV to config settings
nano clamav/clamav_sudoers
sudo visudo -f /etc/sudoers.d/clamav
nano clamav/clamav-clamonacc.service
sudo systemctl edit clamav-clamonacc.service

# Enable and start ClamAV services
sudo systemctl start clamav-freshclam.service clamav-freshclam-once.timer clamav-clamonacc.service clamd@scan.service
sudo systemctl enable clamav-freshclam.service clamav-freshclam-once.timer clamav-clamonacc.service clamd@scan.service

# Installs and initializes rkhunter
sudo dnf install rkhunter
sudo rkhunter --update

# Enable and start firewalld
sudo systemctl start firewalld
sudo systemctl enable firewalld

# Configures firewalld
sudo firewall-cmd --add-service=kdeconnect --permanent
sudo firewall-cmd --reload