variable "project_id" {
  description = "GCP project ID."
  type        = string
}

variable "region" {
  description = "Primary GCP region."
  type        = string
  default     = "us-central1"
}

variable "environment" {
  description = "Deployment environment, for example dev or prod."
  type        = string
}

variable "compute_zone" {
  description = "Zone used for the Compute Engine VM."
  type        = string
}

variable "compute_machine_type" {
  description = "Compute Engine machine type."
  type        = string
  default     = "e2-micro"
}

variable "compute_boot_disk_size" {
  description = "Boot disk size in GB."
  type        = number
  default     = 20
}

variable "compute_frontend_source_ranges" {
  description = "CIDR ranges allowed to access the VM frontend on port 8080."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "subnet_cidr" {
  description = "CIDR for the Cloud Run direct-VPC subnet."
  type        = string
}

variable "database_tier" {
  description = "Cloud SQL machine tier."
  type        = string
}

variable "database_availability_type" {
  description = "Cloud SQL availability type: ZONAL or REGIONAL."
  type        = string
  default     = "ZONAL"
}

variable "database_deletion_protection" {
  type    = bool
  default = true
}

variable "frontend_image" {
  description = "Full Artifact Registry frontend image reference."
  type        = string
}

variable "backend_image" {
  description = "Full Artifact Registry backend image reference."
  type        = string
}

variable "frontend_min_instances" {
  type    = number
  default = 0
}

variable "frontend_max_instances" {
  type    = number
  default = 3
}

variable "backend_min_instances" {
  type    = number
  default = 0
}

variable "backend_max_instances" {
  type    = number
  default = 10
}
