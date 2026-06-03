module "gke" {
  source      = "./modules/gke"
  environment = var.environment
  namespace   = var.namespace
  project_id  = var.gcp_project
  region      = var.gcp_region
  zone        = var.gcp_zone
}

module "cloudsql" {
  source      = "./modules/cloudsql"
  environment = var.environment
  namespace   = var.namespace
  project_id  = var.gcp_project
  region      = var.gcp_region
}

module "cloudstorage" {
  source      = "./modules/cloudstorage"
  environment = var.environment
  namespace   = var.namespace
  project_id  = var.gcp_project
}

module "clouddns" {
  source       = "./modules/clouddns"
  environment  = var.environment
  namespace    = var.namespace
  managed_zone = var.dns_managed_zone
  gke_endpoint = module.gke.endpoint
}
