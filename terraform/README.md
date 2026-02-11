Phase 1 — Terraform Networking

This folder contains Terraform modules and environment examples for the VPC (dev/prod).

Important notes

- Backend configuration is not committed. Copy `terraform/envs/<env>/backend.hcl.example` to `terraform/envs/<env>/backend.hcl`, fill in your S3 bucket and DynamoDB lock table names, then run `terraform init -backend-config=backend.hcl`.
- We intentionally avoid hardcoding account-specific values. Use `terraform.tfvars` or `-var-file` to provide `region`, `azs`, and subnet CIDRs.
- The module `terraform/modules/vpc` expects the following inputs:
  - `azs` (ordered list of AZs)
  - `public_subnet_cidrs` (list matching `azs`)
  - `private_subnet_cidrs` (list matching `azs`)

Quick start (example)

1. Create an S3 bucket and DynamoDB table for state locking.
2. Copy and fill `terraform/envs/dev/backend.hcl`.
3. Run:

```bash
cd terraform/envs/dev
terraform init -backend-config=backend.hcl
terraform plan -var-file=terraform.tfvars
# terraform apply -var-file=terraform.tfvars (you will run this)
```

Costs: small; created NAT gateway (single AZ) will incur small hourly cost. Use dev carefully.
