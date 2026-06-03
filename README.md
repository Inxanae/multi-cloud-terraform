# Multi-Cloud Terraform Infrastructure

Multi-cloud infrastructure automation for AWS and GCP using Terraform, GitHub Actions, and HashiCorp Vault.

## Overview

- AWS: EKS, RDS, S3, Route 53
- GCP: GKE, Cloud SQL, Cloud Storage, Cloud DNS
- Remote state backends: AWS S3 and GCS
- Environments: `dev`, `staging`, `prod`
- GitHub Actions matrix pipeline for parallel AWS/GCP planning and applying
- Vault dynamic credential request integration for AWS and GCP

## Repository Structure

- `terraform/aws/` - AWS environment and module definitions
- `terraform/gcp/` - GCP environment and module definitions
- `terraform/envs/` - Environment-specific variables and backend config
- `scripts/` - Vault credential automation and helper scripts
- `.github/workflows/terraform-multi-cloud.yaml` - CI/CD pipeline

## Quickstart

1. Install Terraform 1.6+
2. Configure Vault with AWS/GCP auth and dynamic secrets
3. Update backend config files in `terraform/envs/` for your buckets
4. Run one of the sample commands:

```bash
terraform -chdir=terraform/aws init -backend-config=../envs/dev/backend-aws.tfvars
terraform -chdir=terraform/aws plan -var-file=../envs/dev/aws.tfvars
```

## Vault Dynamic Credentials

Use the Python helper to fetch short-lived credentials from Vault:

```bash
python3 scripts/vault_dynamic_secrets.py --cloud aws --role aws-eks-role
python3 scripts/vault_dynamic_secrets.py --cloud gcp --role gcp-terraform-role
```
