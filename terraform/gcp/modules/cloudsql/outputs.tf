output "instance_connection_name" {
  value = google_sql_database_instance.db.connection_name
}

output "database_name" {
  value = google_sql_database.app_db.name
}
