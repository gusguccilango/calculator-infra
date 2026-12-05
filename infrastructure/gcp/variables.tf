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
  description = "CIDR for the Compute Engine subnet."
  type        = string
}
