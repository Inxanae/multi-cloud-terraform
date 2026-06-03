resource "google_dns_record_set" "gke" {
  name         = "gke.${var.environment}.example.com."
  managed_zone = var.managed_zone
  type         = "A"
  ttl          = 300
  rrdatas      = [var.gke_endpoint]
}
