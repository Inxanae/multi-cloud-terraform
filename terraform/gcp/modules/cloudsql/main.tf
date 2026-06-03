resource "google_sql_database_instance" "db" {
  name             = "${var.namespace}-${var.environment}-sql"
  database_version = "POSTGRES_15"
  region           = var.region

  settings {
    tier = "db-f1-micro"
    ip_configuration {
      ipv4_enabled = false
    }
  }
}

resource "google_sql_database" "app_db" {
  instance = google_sql_database_instance.db.name
  name     = "appdb"
}
