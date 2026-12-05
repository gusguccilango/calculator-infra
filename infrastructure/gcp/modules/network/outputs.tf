output "network_id" {
  value = google_compute_network.main_network.id
}

output "network_self_link" {
  value = google_compute_network.main_network.self_link
}

output "subnet_id" {
  value = google_compute_subnetwork.main_subnet.id
}
#
#output "private_service_connection" {
#  value = google_service_networking_connection.private_service_access.id
#}
