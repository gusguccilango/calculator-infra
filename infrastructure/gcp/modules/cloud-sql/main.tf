resource "random_password" "database" {
  length           = 24
  special          = true
  override_special = "!#$%&*()-_=+[]{}"
}

resource "google_sql_database_instance" "calculator" {
  name                = "calculator-${var.environment}"
  project             = var.project_id
  region              = var.region
  database_version    = "POSTGRES_17"
  deletion_protection = var.deletion_protection

  settings {
    tier              = var.database_tier
    availability_type = var.availability_type
    disk_type         = "PD_SSD"
    disk_size         = 10

    ip_configuration {
      ipv4_enabled                                  = false
      private_network                               = var.network_self_link
      enable_private_path_for_google_cloud_services = true
    }

    backup_configuration {
      enabled                        = true
      point_in_time_recovery_enabled = true
      start_time                     = "03:00"
    }
  }
}

resource "google_sql_database" "calculator" {
  name     = "calculator"
  project  = var.project_id
  instance = google_sql_database_instance.calculator.name
}

resource "google_sql_user" "calculator" {
  name     = "calculator_user"
  project  = var.project_id
  instance = google_sql_database_instance.calculator.name
  password = random_password.database.result
}

resource "google_secret_manager_secret" "database_password" {
  secret_id = "calculator-db-password-${var.environment}"
  project   = var.project_id

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "database_password" {
  secret      = google_secret_manager_secret.database_password.id
  secret_data = random_password.database.result
}
