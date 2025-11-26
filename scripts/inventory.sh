#!/bin/bash
set -e

# Get Terraform outputs
BLUE_IP=$(terraform -chdir=terraform output -raw blue_web_ip)
GREEN_IP=$(terraform -chdir=terraform output -raw green_web_ip)

# Ensure SSH private key is present for CI/CD
mkdir -p ~/.ssh
echo "$SSH_PRIVATE_KEY" > ~/.ssh/id_rsa
chmod 600 ~/.ssh/id_rsa

# Write dynamic inventory
cat <<EOF > ansible/inventories/hosts.yml
all:
  children:
    blue:
      hosts:
        blue_server:
          ansible_host: $BLUE_IP
          ansible_user: ubuntu
          ansible_ssh_private_key_file: /home/ansible/aws_keys/ansible-key.pem
    green:
      hosts:
        green_server:
          ansible_host: $GREEN_IP
          ansible_user: ubuntu
          ansible_ssh_private_key_file: /home/ansible/aws_keys/ansible-key.pem
EOF

echo ">>> Dynamic inventory generated:"
cat ansible/inventories/hosts.yml


