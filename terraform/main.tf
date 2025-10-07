terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.3.0"
}

provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "devops_commands" {
  bucket = var.s3_bucket_name
  acl    = "private"
  tags = {
    Name = "devops-commands-bucket"
  }
}

resource "aws_instance" "demo" {
  ami           = var.ami_id
  instance_type = var.instance_type
  tags = {
    Name = "devops-demo-instance"
  }
}

output "s3_bucket" {
  value = aws_s3_bucket.devops_commands.id
}

output "instance_id" {
  value = aws_instance.demo.id
}
