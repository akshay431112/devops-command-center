#!/bin/bash
# Sync frontend to S3 bucket (example)
if [ -z "$1" ]; then
  echo "Usage: $0 <s3-bucket-name>"
  exit 1
fi
aws s3 sync . s3://$1 --exclude ".git/*" --acl public-read
echo "Deployed to s3://$1"
