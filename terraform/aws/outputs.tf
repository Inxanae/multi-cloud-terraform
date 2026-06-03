output "eks_cluster_endpoint" {
  description = "EKS cluster Kubernetes API endpoint"
  value       = module.eks.cluster_endpoint
}

output "rds_endpoint" {
  description = "RDS database endpoint"
  value       = module.rds.db_endpoint
}

output "app_bucket_name" {
  description = "AWS S3 bucket created for application storage"
  value       = module.storage.bucket_name
}
