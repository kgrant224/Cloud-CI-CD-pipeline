#!/bin/bash
set -e

echo ">>> Running Terraform apply (provision infra)..."
terraform -chdir=terraform apply -auto-approve

echo ">>> Generating dynamic Ansible inventory..."
bash scripts/inventory.sh

echo ">>> Running Ansible playbook(s)..."
ansible-playbook -i ansible/inventories/hosts.yml ansible/playbooks/site.yml

