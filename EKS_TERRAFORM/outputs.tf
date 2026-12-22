data "aws_caller_identity" "current" {}

output "terraform_execution_identity" {
  description = "IAM identity used by Terraform"
  value       = data.aws_caller_identity.current.arn
}

output "vpc_id" {
  description = "Kyra VPC ID"
  value       = aws_vpc.kyra_vpc.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = aws_subnet.private[*].id
}

output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.kyra.name
}

output "eks_cluster_endpoint" {
  description = "EKS Kubernetes API endpoint"
  value       = aws_eks_cluster.kyra.endpoint
}

output "eks_node_group_name" {
  description = "EKS managed node group name"
  value       = aws_eks_node_group.kyra_nodes.node_group_name
}
