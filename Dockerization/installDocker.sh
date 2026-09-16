#!/bin/bash

set -euo pipefail

echo "=========================================="
echo " Installing Docker"
echo "=========================================="

# Update packages
sudo apt-get update -y

# Install prerequisites
sudo apt-get install -y ca-certificates curl git

# Docker GPG key
sudo install -m 0755 -d /etc/apt/keyrings

if [ ! -f /etc/apt/keyrings/docker.asc ]; then
    sudo curl -fsSL \
        https://download.docker.com/linux/ubuntu/gpg \
        -o /etc/apt/keyrings/docker.asc
fi

sudo chmod a+r /etc/apt/keyrings/docker.asc

# Docker repository
DOCKER_REPO="/etc/apt/sources.list.d/docker.list"

if [ ! -f "$DOCKER_REPO" ]; then
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" \
        | sudo tee "$DOCKER_REPO" > /dev/null
fi

# Update repositories
sudo apt-get update -y

# Install Docker (+ Compose plugin)
sudo apt-get install -y \
    docker-ce \
    docker-ce-cli \
    containerd.io \
    docker-buildx-plugin \
    docker-compose-plugin

# Enable and start Docker
sudo systemctl enable --now docker

# Add ubuntu user to docker group
if ! groups ubuntu | grep -q '\bdocker\b'; then
    sudo usermod -aG docker ubuntu
    echo "Added ubuntu user to docker group."
else
    echo "ubuntu user is already in docker group."
fi

echo ""
echo "=========================================="
echo " Cloning / Updating Repository"
echo "=========================================="

REPO_DIR="/home/ubuntu/three-tier-aws-deployment"
REPO_URL="https://github.com/sarowar-alam/three-tier-aws-deployment.git"

if [ -d "$REPO_DIR/.git" ]; then

    echo "Repository already exists. Updating..."

    cd "$REPO_DIR"

    git fetch --all
    git pull

else

    if [ -d "$REPO_DIR" ]; then
        echo "Directory exists but is not a Git repository."
        echo "Skipping clone."
    else
        git clone "$REPO_URL" "$REPO_DIR"
    fi

fi

echo ""
echo "=========================================="
echo " Completed Successfully"
echo "=========================================="

echo "Docker:"
sudo docker --version

echo ""
echo "Docker Compose:"
sudo docker compose version

echo ""
echo "Repository:"
echo "$REPO_DIR"

echo ""
echo "Note: If this is the first run, log out/in or reboot"
echo "before using docker without sudo."