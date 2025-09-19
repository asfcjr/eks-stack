terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket         = "eks-tfstate-749698443047"
    key            = "eks-stack/networking/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "eks-state-locking-749698443047"
  }
}