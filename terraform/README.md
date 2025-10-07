# Terraform AWS Example

This Terraform configuration will create:
- 1 S3 bucket (name set in variables.tf)
- 1 EC2 instance (AMI and instance_type configurable)

**Before running:**
- Ensure AWS credentials are configured (env vars or AWS CLI).
- Update `s3_bucket_name` to a globally unique name.
- Choose a valid `ami_id` for the chosen region.

Commands:
```
cd terraform
terraform init
terraform plan
terraform apply -auto-approve
```
