resource "google_artifact_registry_repository" "calculator" {
  project       = var.project_id
  location      = var.region
  repository_id = "calculator-${var.environment}"
  format        = "DOCKER"
  description   = "Calculator container images for ${var.environment}"
}
