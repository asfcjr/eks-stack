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


variable "remote_backend" {
  type = object({
    state_locking = object({
      billing_mode = string
      hash_key     = string
      attribute = object({
        name = string
        type = string
      })
    })
  })

  default = {
    state_locking = {
      billing_mode = "PAY_PER_REQUEST"
      hash_key     = "LockID"
      attribute = {
        name = "LockID"
        type = "S"
        }
      }
    }
  }