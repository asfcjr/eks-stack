variable "region" {
  type    = string
  default = "us-east-1"
}

variable "tags" {
  type = map(string)
  default = {
    Project     = "eks-stack"
    Environment = "production"
    ManagedBy   = "terraform"

  }
}

variable "eks_cluster" {
  type = object({
    name                      = string
    version                   = string
    role_name                 = string
    enabled_cluster_log_types = list(string)
    access_config = object({
      authentication_mode = string
    })

    node_group = object({
      name           = string
      instance_types = list(string)
      capacity_type  = string
      ami_type       = string

      scaling_config = object({
        desired_size = number
        max_size     = number
        min_size     = number
      })

    })

  })

  default = {
    name                      = "production-cluster"
    version                   = "1.33"
    role_name                 = "eks-stack-cluster-role"
    enabled_cluster_log_types = ["audit", "api", "authenticator", "controllerManager", "scheduler"]

    access_config = {
      authentication_mode = "API_AND_CONFIG_MAP"
    }

    node_group = {
      name           = "production-node-group"
      instance_types = ["t3.medium"]
      capacity_type  = "ON_DEMAND"
      ami_type       = "AL2023_x86_64_STANDARD"

      scaling_config = {
        desired_size = 1
        max_size     = 2
        min_size     = 1
      }

    }

  }
}
