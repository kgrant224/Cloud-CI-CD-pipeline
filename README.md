# Blue/Green EC2 Deployment with Terraform & Ansible

This repository demonstrates a full **Blue/Green EC2 deployment** on AWS using **Terraform** for infrastructure provisioning and **Ansible** for configuration management. The deployment is fully automated via **GitLab CI/CD**.

---

## **Project Structure**

project/
├── ansible/
│ ├── inventories/ # Ansible inventories (dynamic + static)
│ ├── playbooks/ # Ansible playbooks
│ └── roles/ # Optional roles
├── keys/ # SSH keys (local testing only)
├── scripts/
│ ├── deploy.sh # Full automation script (Terraform + Ansible)
│ └── inventory.sh # Generates dynamic inventory from Terraform outputs
└── terraform/
├── main.tf
├── provider.tf
├── outputs.tf
├── terraform.tfvars
└── variables.tf


---

## **Prerequisites**

- AWS account with programmatic access.
- GitLab repository (for CI/CD).
- Local machine with:
  - Terraform >= 1.6
  - Ansible >= 2.15
  - Bash / Unix shell
  - SSH key pair for EC2 access

---

## **Setup Instructions**

### **1. Configure AWS Credentials**

Export locally (for manual testing):

```bash
export AWS_ACCESS_KEY_ID=REDACTED
export AWS_SECRET_ACCESS_KEY=REDACTED
