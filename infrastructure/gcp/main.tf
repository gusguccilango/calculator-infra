locals {
  required_services = toset([
    "artifactregistry.googleapis.com",
    "compute.googleapis.com",
    "run.googleapis.com",
    "sqladmin.googleapis.com",
    "servicenetworking.googleapis.com",
    "secretmanager.googleapis.com",
  ])
}

resource "google_project_service" "required" {
  for_each = local.required_services
  project  = var.project_id
  service  = each.value

  disable_on_destroy = false
}

module "network" {
  source = "./modules/network"

  project_id  = var.project_id
  environment = var.environment
  region      = var.region
  subnet_cidr = var.subnet_cidr

  depends_on = [google_project_service.required]
}

module "artifact_registry" {
  source = "./modules/artifact-registry"

  project_id  = var.project_id
  environment = var.environment
  region      = var.region

  depends_on = [google_project_service.required]
}

module "compute_engine" {
  source = "./modules/compute-engine"

  project_id             = var.project_id
  environment            = var.environment
  zone                   = var.compute_zone
  machine_type           = var.compute_machine_type
  boot_disk_size         = var.compute_boot_disk_size
  network_id             = module.network.network_id
  subnet_id              = module.network.subnet_id
  frontend_source_ranges = var.compute_frontend_source_ranges

  depends_on = [module.network]
}

module "database" {
  source = "./modules/cloud-sql"

  project_id          = var.project_id
  environment         = var.environment
  region              = var.region
  network_self_link   = module.network.network_self_link
  database_tier       = var.database_tier
  availability_type   = var.database_availability_type
  deletion_protection = var.database_deletion_protection

  depends_on = [module.network]
}

module "backend" {
  source = "./modules/cloud-run"

  project_id    = var.project_id
  environment   = var.environment
  region        = var.region
  name          = "backend"
  image         = var.backend_image
  port          = 3000
  subnet_id     = module.network.subnet_id
  network_id    = module.network.network_id
  min_instances = var.backend_min_instances
  max_instances = var.backend_max_instances

  environment_variables = {
    DB_HOST = module.database.private_ip
    DB_PORT = "5432"
    DB_NAME = module.database.database_name
    DB_USER = module.database.database_user
  }

  secret_variables = {
    DB_PASSWORD = module.database.password_secret_id
  }
}

resource "google_secret_manager_secret_iam_member" "backend_database_password" {
  secret_id = module.database.password_secret_id
  project   = var.project_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${module.backend.service_account_email}"
}

module "frontend" {
  source = "./modules/cloud-run"

  project_id    = var.project_id
  environment   = var.environment
  region        = var.region
  name          = "frontend"
  image         = var.frontend_image
  port          = 80
  subnet_id     = module.network.subnet_id
  network_id    = module.network.network_id
  min_instances = var.frontend_min_instances
  max_instances = var.frontend_max_instances
}
