output "cluster_name" { value = aws_eks_cluster.training.name }
output "cluster_endpoint" { value = aws_eks_cluster.training.endpoint }
output "cluster_arn" { value = aws_eks_cluster.training.arn }
output "node_group_name" { value = aws_eks_node_group.training.node_group_name }
output "vpc_id" { value = aws_vpc.eks.id }
