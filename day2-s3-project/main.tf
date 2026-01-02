terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_s3_bucket" "demo_bucket" {
  bucket = "nikhil-terraform-demo-bucket"

  tags = {
    Project = "Terraform Training"
    Owner   = "Nikhil"
  }
}
