# DevOps Command Center & CI/CD Lab

This repository is a **DevOps knowledge hub + CI/CD lab**. It includes:
- A static frontend (HTML/CSS/JS) to browse commands & guides.
- Markdown command guides: Docker, Kubernetes, Terraform, AWS, GitHub Actions, Jenkins.
- CI/CD examples: GitHub Actions workflows + Jenkinsfile.
- Terraform example (real): creates an S3 bucket & a small EC2 instance (requires AWS creds).
- Instructions for using Docker with Kubernetes and AWS ECR.

**Note:** This project contains example IaC and CI workflows. Review before running `terraform apply` or using AWS credentials.

---
## How to use
1. Extract files and push to a GitHub repo.
2. Enable GitHub Pages (optional) to host the frontend (`/index.html`).
3. For Terraform: configure AWS credentials (AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY) and run `terraform init` then `terraform apply` in `/terraform`.
4. GitHub Actions workflows are in `.github/workflows/` — update secrets for AWS credentials if you want them to run Terraform automatically.
