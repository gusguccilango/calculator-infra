variable "project_id" {
  type = string
}

variable "environment" {
  type = string
}

variable "zone" {
  type = string
}

variable "machine_type" {
  type = string
}

variable "boot_disk_size" {
  type = number
}

variable "network_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "frontend_source_ranges" {
  type        = list(string)
  description = "CIDR ranges allowed to access the frontend port."
}
