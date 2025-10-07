variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "s3_bucket_name" {
  type    = string
  description = "Unique S3 bucket name (must be globally unique)"
  default = "devops-command-center-example-1234567890"
}

variable "ami_id" {
  type    = string
  description = "AMI ID to use for EC2 (region specific)"
  default = "ami-0c02fb55956c7d316"
}

variable "instance_type" {
  type    = string
  default = "t2.micro"
}
