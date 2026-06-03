module "storage" {
  source      = "./modules/s3"
  environment = var.environment
  namespace   = var.namespace
}

module "eks" {
  source      = "./modules/eks"
  environment = var.environment
  namespace   = var.namespace
  region      = var.aws_region
}

module "rds" {
  source             = "./modules/rds"
  environment        = var.environment
  namespace          = var.namespace
  region             = var.aws_region
  subnet_ids         = module.eks.private_subnet_ids
  security_group_ids = [module.eks.security_group_id]
  db_password        = var.db_password
}

module "route53" {
  source       = "./modules/route53"
  environment  = var.environment
  namespace    = var.namespace
  zone_id      = var.route53_zone_id
  cluster_dns  = module.eks.cluster_endpoint
  gke_dns_name = "gke.${var.environment}.example.com"
}
