# Azure Kubernetes Networking Module

This repository contains the Terraform code to provision a secure network foundation for a Kubernetes cluster in Azure.

## Architecture
* **Virtual Network:** 10.0.0.0/16 (West Europe)
* **Subnet:** 10.0.1.0/24 (Dedicated for K8s Nodes)
* **Security:**
  * HTTPS (443) allowed from the Internet.
  * Kubernetes API (6443) restricted strictly to the Office IP range.

## Prerequisites
* Terraform v1.5+
* Azure Subscription

## Usage
1. Initialize Terraform:
   ```terraform init```

2. Create a `terraform.tfvars` file to define sensitive variables (or pass it via command line):
    
    Terraform
    
        office_ip_range = "203.0.113.0/24" # Replace with actual office IP
        resource_group_name = "rg-relex-test"
    
3.Plan the deployment (safety check): always verify changes before applying:
   ```terraform plan```

4. Apply the configuration:
    ```terraform apply```
