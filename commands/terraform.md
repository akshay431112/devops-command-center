# Terraform Guide & Use Cases

## Common commands
```bash
terraform init
terraform fmt
terraform validate
terraform plan -out=plan.tfplan
terraform apply plan.tfplan
```

## Use case: Provisioning AWS infra (S3 + EC2)
- Write provider configuration and resources in terraform/*.tf
- Use GitHub Actions to run `terraform fmt/validate/plan` on PRs
- Run `terraform apply` on `main` (use environment secrets for AWS credentials)

## Tips
- Use remote state (S3 + DynamoDB) for team collaboration.
- Keep secrets out of repo; use GitHub Secrets or Vault.
