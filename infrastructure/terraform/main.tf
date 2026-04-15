terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "paperclip-mvp-tfstate"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "paperclip-mvp-tflock"
    encrypt        = true
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "paperclip-mvp"
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}
