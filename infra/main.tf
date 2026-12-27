terraform {
  required_version = "<= 1.17.2"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "eu-central-2"
}

resource "aws_s3_bucket" "demo" {
  bucket = "my-org-demo-CHANGE-ME"
}