#!/bin/bash

set -e

echo "==> Installing packages"

sudo apt update
sudo apt install -y tlp tlp-rdw lm-sensors

echo
echo "==> Enabling thinkpad fan control"

echo "options thinkpad_acpi fan_control=1" | \
sudo tee /etc/modprobe.d/thinkpad_acpi.conf

echo
echo "==> Copying TLP config"

sudo cp tlp.conf /etc/tlp.conf

echo
echo "==> Reloading modules"

sudo modprobe -r thinkpad_acpi || true
sudo modprobe thinkpad_acpi fan_control=1

echo
echo "==> Restarting TLP"

sudo systemctl enable tlp
sudo systemctl restart tlp

echo
echo "==> Making scripts executable"

chmod +x boost
chmod +x fan
chmod +x mode

echo
echo "==> Installation complete"
