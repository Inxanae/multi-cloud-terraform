variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "gcp_project" {
  description = "GCP project ID"
  type        = string
}

variable "gcp_region" {
  description = "Primary GCP region"
  type        = string
  default     = "us-central1"
}

variable "gcp_zone" {
  description = "Primary GCP zone"
  type        = string
  default     = "us-central1-a"
}

variable "namespace" {
  description = "Prefix namespace for GCP resources"
  type        = string
  default     = "multi-cloud"
}

variable "remote_state_bucket" {
  description = "GCS bucket used for Terraform remote state"
  type        = string
}

variable "dns_managed_zone" {
  description = "GCP Cloud DNS managed zone name"
  type        = string
}
