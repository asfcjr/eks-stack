provider "aws" {
  region = var.region
  default_tags {
    tags = var.tags
  }
  assume_role {
    role_arn    = var.assume_role.role_arn
    external_id = var.assume_role.external_id
  }
}

variable "vpc" {
  type = object({
    cidr_block            = string
    name                  = string
    internet_gateway_name = string
  })

  default = {
      cidr_block            = "10.0.0.0/24"
      name                  = "eks-vpc"
      internet_gateway_name = "igw"
    }
  }