#!/bin/bash

LEVEL="$1"

if [[ -z "$LEVEL" ]]; then
    echo "Usage:"
    echo "./fan <0-7|auto|full-speed|disengaged>"
    exit 1
fi

echo level "$LEVEL" | sudo tee /proc/acpi/ibm/fan

echo
cat /proc/acpi/ibm/fan
