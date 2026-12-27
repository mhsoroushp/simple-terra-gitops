terraform {
  required_version = "<= 1.17.2"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket         = "terraform-state-1795533974"
    key            = "aws-terra-gitops-prod/prod/terraform.tfstate"
    region         = "eu-central-2"
    use_lockfile  = "true"
    encrypt        = true
  }
}

provider "aws" {
  region = "eu-central-2"
}

resource "aws_s3_bucket" "demo" {
  bucket = "my-org-demo-bucket-123445678906544"

  tags = {
    Name = "github test bucket"
    Environment = "NULL"
  }
}

resource "aws_s3_bucket" "demo1" {
  bucket = "my-org-demo-bucket-1234456789065445555"

  tags = {
    Name = "github test bucket555"
    Environment = "NULL"
  }
}