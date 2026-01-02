terraform {
  backend "s3" {
    bucket         = "nikhil-terraform-state-bucket"
    key            = "dev/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock-table"
    encrypt        = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# S3 Bucket for Terraform Remote State
resource "aws_s3_bucket" "tf_state_bucket" {
  bucket = "nikhil-terraform-state-bucket"

  tags = {
    Project = "Terraform Training"
    Owner   = "Nikhil"
  }
}

# Enable versioning (important for state recovery)
resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.tf_state_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

# DynamoDB lock table (prevents parallel applies)
resource "aws_dynamodb_table" "tf_lock_table" {
  name         = "terraform-lock-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
