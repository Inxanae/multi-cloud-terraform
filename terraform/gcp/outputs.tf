output "gke_endpoint" {
  value = module.gke.endpoint
}

output "cloudsql_instance" {
  value = module.cloudsql.instance_connection_name
}

output "storage_bucket_name" {
  value = module.cloudstorage.bucket_name
}

output "dns_record_name" {
  value = module.clouddns.dns_record_name
}
