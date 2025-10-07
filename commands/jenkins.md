# Jenkins - Pipelines & Usage

## Declarative Pipeline Example (Jenkinsfile)
See Jenkinsfile in repo. Typical stages:
- Checkout
- Build (docker build)
- Test
- Terraform Init/Plan/Apply (or trigger separate job)
- Notify (Slack / Email)

## Running Jenkins
- Install Jenkins (Docker or VM)
- Install required plugins: Git, Pipeline, GitHub Integration, Credentials Binding
