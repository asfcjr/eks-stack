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
    cidr_block                = string
    name                      = string
    internet_gateway_name     = string
    public_route_table_name   = string
    nat_gateway_1a            = string
    nat_gateway_1b            = string
    elastic_ip_nat_gateway_1a = string
    elastic_ip_nat_gateway_1b = string
    private_route_table_1a    = string
    private_route_table_1b    = string
    enable_nat_gateway        = bool

    public_subnets = list(object({
      cidr_block              = string
      availability_zone       = string
      map_public_ip_on_launch = bool
      name                    = string
    }))

    private_subnets = list(object({
      cidr_block              = string
      availability_zone       = string
      map_public_ip_on_launch = bool
      name                    = string
    }))

  })

  default = {

    private_route_table_1a = "private-route-table-1a"
    private_route_table_1b = "private-route-table-1b"

    enable_nat_gateway        = false
    nat_gateway_1a            = "nat-gateway-1a"
    nat_gateway_1b            = "nat-gateway-1b"
    elastic_ip_nat_gateway_1a = "eip-nat-gateway-1a"
    elastic_ip_nat_gateway_1b = "eip-nat-gateway-1b"
    public_route_table_name   = "public-route-table"
    cidr_block                = "10.0.0.0/24"
    name                      = "eks-vpc"
    internet_gateway_name     = "igw"

    private_subnets = [
      {
        cidr_block              = "10.0.0.32/27"
        availability_zone       = "us-east-1a"
        map_public_ip_on_launch = false
        name                    = "private-1a"
      },
      {
        cidr_block              = "10.0.0.96/27"
        availability_zone       = "us-east-1b"
        map_public_ip_on_launch = false
        name                    = "private-1b"
      }
    ]

    public_subnets = [
      {
        cidr_block              = "10.0.0.0/27"
        availability_zone       = "us-east-1a"
        map_public_ip_on_launch = true
        name                    = "public-1a"
      },
      {
        cidr_block              = "10.0.0.64/27"
        availability_zone       = "us-east-1b"
        map_public_ip_on_launch = true
        name                    = "public-1b"
      }
    ]
  }
}
