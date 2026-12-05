output "network_id" {
  value = google_compute_network.main.id
}

output "network_self_link" {
  value = google_compute_network.main.self_link
}

output "subnet_id" {
  value = google_compute_subnetwork.cloud_run.id
}

output "private_service_connection" {
  value = google_service_networking_connection.private_service_access.id
}
