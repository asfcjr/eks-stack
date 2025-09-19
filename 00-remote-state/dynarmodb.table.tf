resource "aws_dynamodb_table" "this" {
  name         = "eks-state-locking-${data.aws_caller_identity.current.account_id}"
  billing_mode = var.remote_backend.state_locking.billing_mode
  hash_key     = var.remote_backend.state_locking.hash_key

  attribute {
    name = var.remote_backend.state_locking.attribute.name
    type = var.remote_backend.state_locking.attribute.type
  }
}