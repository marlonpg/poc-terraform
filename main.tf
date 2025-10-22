# Terraform configuration block - defines minimum version and required providers
terraform {
  required_version = ">= 1.0"  # Minimum Terraform version needed
  required_providers {
    aws = {
      source  = "hashicorp/aws"  # Official AWS provider from HashiCorp
      version = "~> 5.0"         # Use AWS provider version 5.x
    }
  }
}

# AWS provider configuration - tells Terraform how to connect to AWS (LocalStack)
provider "aws" {
  region                      = var.aws_region              # AWS region to use
  access_key                  = "test"                      # Fake credentials for LocalStack
  secret_key                  = "test"                      # Fake credentials for LocalStack
  skip_credentials_validation = true                        # Don't validate credentials (LocalStack)
  skip_metadata_api_check     = true                        # Skip AWS metadata checks
  skip_requesting_account_id  = true                        # Don't request AWS account ID
  s3_use_path_style           = true                        # Use path-style URLs for S3 (required for LocalStack)

  endpoints {
    s3 = "http://localhost:4566"  # Point S3 requests to LocalStack instead of AWS
  }
}

# S3 bucket resource - creates an S3 bucket with a unique name
resource "aws_s3_bucket" "example" {
  bucket = "${var.project_name}-bucket-${random_id.bucket_suffix.hex}"  # Bucket name with random suffix
}

# Random ID resource - generates a random hex string to make bucket names unique
resource "random_id" "bucket_suffix" {
  byte_length = 4  # Generate 4 bytes (8 hex characters)
}