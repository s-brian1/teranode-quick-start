#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

# Load environment variables from the configuration file
if [ -f ../configs/teranode.env ]; then
    export $(grep -v '^#' ../configs/teranode.env | xargs)
else
    echo "Configuration file not found!"
    exit 1
fi

# Pull the necessary images
echo "Pulling teranode image..."
podman pull bsv-blockchain/teranode:latest

# Create and start the teranode container
echo "Creating and starting the teranode container..."
podman run -d \
    --name teranode \
    --env-file ../configs/teranode.env \
    -p 3000:3000 \
    bsv-blockchain/teranode:latest

echo "Teranode is up and running!"