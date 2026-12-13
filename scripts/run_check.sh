#!/bin/bash

echo "Starting UrbanMove Blockchain Verification..."

cd "$(dirname "$0")" || exit 1

py blockchain_check.py

if [ $? -eq 0 ]; then
    echo "Verification completed successfully."
else
    echo "Verification failed."
    exit 1
fi
