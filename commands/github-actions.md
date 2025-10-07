# GitHub Actions - Examples & Patterns

## Terraform CI (example)
See .github/workflows/terraform-ci.yml in this repo for a working example.
Key steps:
- checkout
- setup Terraform
- terraform fmt/validate/plan
- terraform apply (on main) using GitHub Secrets for AWS credentials

## Deploy frontend to GitHub Pages
Use `peaceiris/actions-gh-pages` to publish `/` or `docs/` folder to GitHub Pages.
