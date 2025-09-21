resource "aws_eks_access_entry" "default_user" {
  cluster_name  = aws_eks_cluster.this.name
  principal_arn = local.default_user
  type          = "STANDARD"
}

resource "aws_eks_access_policy_association" "admin_policy" {
  cluster_name  = aws_eks_cluster.this.name
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
  principal_arn = local.default_user

  access_scope {
    type = "cluster"
  }
}
