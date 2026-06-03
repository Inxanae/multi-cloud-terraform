variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "namespace" {
  description = "Prefix namespace for AWS resources"
  type        = string
  default     = "multi-cloud"
}

variable "remote_state_bucket" {
  description = "S3 bucket used for Terraform remote state"
  type        = string
}

variable "route53_zone_id" {
  description = "Route 53 hosted zone ID for application domains"
  type        = string
}

variable "db_password" {
  description = "Database password for the RDS instance"
  type        = string
  sensitive   = true
}
