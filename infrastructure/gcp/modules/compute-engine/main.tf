resource "google_service_account" "calculator_vm" {
  account_id   = "calculator-vm-${var.environment}"
  display_name = "Calculator VM ${var.environment}"
  project      = var.project_id
}

resource "google_compute_instance" "calculator" {
  name         = "calculator-${var.environment}"
  project      = var.project_id
  zone         = var.zone
  machine_type = var.machine_type
  tags         = ["calculator-${var.environment}", "http-frontend"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = var.boot_disk_size
      type  = "pd-balanced"
    }
  }

  network_interface {
    network    = var.network_id
    subnetwork = var.subnet_id

    access_config {}
  }

  metadata_startup_script = <<-EOT
    #!/bin/bash
    set -eu
    apt-get update
    apt-get install -y docker.io docker-compose-plugin git
    systemctl enable --now docker
  EOT

  service_account {
    email  = google_service_account.calculator_vm.email
    scopes = ["cloud-platform"]
  }
}

resource "google_compute_firewall" "frontend" {
  name    = "calculator-${var.environment}-frontend"
  project = var.project_id
  network = var.network_id

  direction     = "INGRESS"
  priority      = 1000
  source_ranges = var.frontend_source_ranges
  target_tags   = ["calculator-${var.environment}"]

  allow {
    protocol = "tcp"
    ports    = ["8080"]
  }
}
