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
