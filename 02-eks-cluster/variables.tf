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
  })

  default = {
    name                      = "production-cluster"
    version                   = "1.33"
    role_name                 = "eks-stack-cluster-role"
    enabled_cluster_log_types = ["audit", "api", "authenticator", "controllerManager", "scheduler"]

    access_config = {
      authentication_mode = "API_AND_CONFIG_MAP"
    }
  }
}
