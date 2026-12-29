#!/bin/bash
# Instala las herramientas en la MV de control
set -euo pipefail
sudo apt update
sudo apt install -y curl wget gnupg git nano openssh-client sshpass pipx iputils-ping

wget -qO - https://apt.releases.hashicorp.com/gpg | sudo gpg --yes --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(. /etc/os-release && echo $VERSION_CODENAME) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update
sudo apt install -y terraform

pipx install --include-deps ansible
pipx ensurepath
echo "Listo. Ejecuta: source ~/.bashrc"
