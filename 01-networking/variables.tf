variable "region" {
  type    = string
  default = "us-east-1"
}

variable "assume_role" {
  type = object({
    role_arn    = string
    external_id = string
  })

  default = {
    role_arn    = "arn:aws:iam::749698443047:role/tf-role"
    external_id = "d26474f4-4f1d-4070-9f16-ccd1a7a64f41"
  }

}

variable "tags" {
  type = map(string)
  default = {
    Project     = "eks-stack"
    Environment = "production"
    ManagedBy   = "terraform"

  }
}

variable "vpc" {
  type = object({
    cidr_block            = string
    name                  = string
    internet_gateway_name = string
    public_route_table_name = string

    public_subnets = list(object({
      cidr_block            = string
      availability_zone     = string
      map_public_ip_on_launch = bool
      name                  = string
    }))
  })

  default = {
    public_subnets = [
      {
        cidr_block            = "10.0.0.0/27"
        availability_zone     = "us-east-1a"
        map_public_ip_on_launch = true
        name                  = "eks-public-subnet-1a"
      },
      {
        cidr_block            = "10.0.0.64/27"
        availability_zone     = "us-east-1b"
        map_public_ip_on_launch = true
        name                  = "eks-public-subnet-1b"
      }
    ]
      public_route_table_name = "eks-public-route-table"
      cidr_block            = "10.0.0.0/24"
      name                  = "eks-vpc"
      internet_gateway_name = "igw"
    }
  }