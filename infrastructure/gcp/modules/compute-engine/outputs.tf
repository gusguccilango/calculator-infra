output "instance_name" {
  value = google_compute_instance.calculator.name
}

output "internal_ip" {
  value = google_compute_instance.calculator.network_interface[0].network_ip
}

output "external_ip" {
  value = google_compute_instance.calculator.network_interface[0].access_config[0].nat_ip
}

output "frontend_url" {
  value = "http://${google_compute_instance.calculator.network_interface[0].access_config[0].nat_ip}:8080"
}
