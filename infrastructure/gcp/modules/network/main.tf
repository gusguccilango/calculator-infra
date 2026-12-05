resource "google_compute_network" "main_network" {
  name                    = "calculator-${var.environment}"
  project                 = var.project_id
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "main_subnet" {
  name                     = "calculator-${var.environment}"
  project                  = var.project_id
  region                   = var.region
  network                  = google_compute_network.main_network.id
  ip_cidr_range            = var.subnet_cidr
  private_ip_google_access = true
}
