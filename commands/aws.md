# AWS CLI & Common Services for DevOps

## Configure CLI
```bash
aws configure
# or set AWS_ACCESS_KEY_ID & AWS_SECRET_ACCESS_KEY env vars
```

## Common commands
- S3
```bash
aws s3 ls
aws s3 cp build/ s3://my-bucket/ --recursive --acl public-read
```

- EC2 (basic)
```bash
aws ec2 describe-instances
aws ec2 run-instances --image-id ami-012345 --count 1 --instance-type t2.micro --key-name my-key
```

- ECR (push image)
```bash
aws ecr create-repository --repository-name myapp
# then authenticate and push using docker login as shown in docker.md
```

## AWS services in CI/CD
- Use `aws s3 sync` to deploy static site to S3 website hosting.
- Use `aws cloudformation` for stack management (or Terraform as preferred).
