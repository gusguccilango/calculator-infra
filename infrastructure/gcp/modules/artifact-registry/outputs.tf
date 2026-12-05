output "repository_id" {
  value = google_artifact_registry_repository.calculator.id
}

output "repository_uri" {
  value = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.calculator.repository_id}"
}
