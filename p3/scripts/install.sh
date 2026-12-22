#!/bin/bash

set -e

sudo apt update -y
sudo apt upgrade -y
sudo apt install curl -y

echo "[1/3] Installing Docker..."
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh ./get-docker.sh
sudo usermod -aG docker "$USER"


echo "[2/3] Installing kubectl..."
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
curl -LO "https://dl.k8s.io/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl.sha256"
echo "$(cat kubectl.sha256)  kubectl" | sha256sum --check
chmod +x kubectl
sudo mv ./kubectl /usr/local/bin

echo "[3/3] Installing k3d..."
curl -s https://raw.githubusercontent.com/rancher/k3d/main/install.sh | bash
echo "source <(k3d completion bash)" >> ~/.bashrc

rm "get-docker.sh"
rm "kubectl.sha256"

echo "..::OKAY::.."