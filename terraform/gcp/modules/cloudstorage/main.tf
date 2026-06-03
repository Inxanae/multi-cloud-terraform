resource "google_storage_bucket" "app_bucket" {
  name     = "${var.namespace}-${var.environment}-app-bucket"
  location = var.region

  versioning {
    enabled = true
  }

  uniform_bucket_level_access = true
}
