locals {
  default_user = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:user/tonin"
}
