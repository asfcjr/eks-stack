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