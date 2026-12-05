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

