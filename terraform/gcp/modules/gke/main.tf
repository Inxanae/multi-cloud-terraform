resource "google_container_cluster" "gke" {
  name     = "${var.namespace}-${var.environment}-gke"
  location = var.region

  remove_default_node_pool = true
  network                  = "default"

  addons_config {
    http_load_balancing {
      disabled = false
    }
  }
}

resource "google_container_node_pool" "primary" {
  name     = "${var.namespace}-${var.environment}-node-pool"
  cluster  = google_container_cluster.gke.name
  location = var.zone

  node_config {
    machine_type = "e2-medium"
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform",
    ]
  }

  initial_node_count = 2
}
