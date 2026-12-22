resource "aws_eks_addon" "vpc_cni" {
  cluster_name                = aws_eks_cluster.kyra.name
  addon_name                  = "vpc-cni"
  addon_version               = "v1.23.3-eksbuild.2"
  resolve_conflicts_on_create = "OVERWRITE"

  depends_on = [
    aws_eks_node_group.kyra_nodes
  ]
}

resource "aws_eks_addon" "coredns" {
  cluster_name                = aws_eks_cluster.kyra.name
  addon_name                  = "coredns"
  addon_version               = "v1.14.7-eksbuild.42"
  resolve_conflicts_on_create = "OVERWRITE"

  depends_on = [
    aws_eks_node_group.kyra_nodes
  ]
}

resource "aws_eks_addon" "kube_proxy" {
  cluster_name                = aws_eks_cluster.kyra.name
  addon_name                  = "kube-proxy"
  addon_version               = "v1.37.0-eksbuild.45"
  resolve_conflicts_on_create = "OVERWRITE"

  depends_on = [
    aws_eks_node_group.kyra_nodes
  ]
}
