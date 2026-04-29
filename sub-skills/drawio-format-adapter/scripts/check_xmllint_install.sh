#!/bin/bash

# Check and install xmllint tool if not available

# Check if xmllint is installed
if ! command -v xmllint &> /dev/null; then
    echo "xmllint is not installed. Installing libxml2-utils..."
    sudo apt-get update
    sudo apt-get install -y libxml2-utils

    # Check if installation was successful
    if ! command -v xmllint &> /dev/null; then
        echo "Error: Failed to install xmllint. Please install it manually using: sudo apt-get install libxml2-utils"
        exit 1
    fi
    echo "xmllint installed successfully."
else
    echo "xmllint is already installed."
fi

exit 0