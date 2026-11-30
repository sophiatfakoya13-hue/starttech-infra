output "vpc_id" {
  description = "StartTech VPC ID"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "StartTech public subnet IDs"
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "StartTech private subnet IDs"
  value       = module.networking.private_subnet_ids
}

output "eks_cluster_name" {
  description = "StartTech EKS cluster name"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "StartTech EKS cluster endpoint"
  value       = module.eks.cluster_endpoint
}

output "eks_node_group_name" {
  description = "StartTech EKS managed node group name"
  value       = module.eks.node_group_name
}

output "frontend_bucket_name" {
  description = "StartTech frontend S3 bucket name"
  value       = module.storage.frontend_bucket_name
}

output "frontend_bucket_arn" {
  description = "StartTech frontend S3 bucket ARN"
  value       = module.storage.frontend_bucket_arn
}

output "ecr_repository_url" {
  description = "StartTech backend ECR repository URL"
  value       = module.storage.ecr_repository_url
}

output "ecr_repository_arn" {
  description = "StartTech backend ECR repository ARN"
  value       = module.storage.ecr_repository_arn
}


output "redis_endpoint" {
  description = "StartTech Redis endpoint"
  value       = module.database.redis_endpoint
}

output "redis_port" {
  description = "StartTech Redis port"
  value       = module.database.redis_port
}

output "redis_security_group_id" {
  description = "StartTech Redis security group ID"
  value       = module.database.redis_security_group_id
}

output "frontend_bucket_regional_domain_name" {
  description = "Regional domain name of the StartTech frontend bucket"
  value       = module.storage.frontend_bucket_regional_domain_name
}
output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID"
  value       = module.cdn.cloudfront_distribution_id
}

output "cloudfront_distribution_domain_name" {
  description = "CloudFront distribution domain name"
  value       = module.cdn.cloudfront_distribution_domain_name
}
