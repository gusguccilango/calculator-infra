output "instance_connection_name" {
  value = google_sql_database_instance.calculator.connection_name
}

output "private_ip" {
  value = google_sql_database_instance.calculator.private_ip_address
}

output "database_name" {
  value = google_sql_database.calculator.name
}

output "database_user" {
  value = google_sql_user.calculator.name
}

output "password_secret_id" {
  value = google_secret_manager_secret.database_password.secret_id
}
