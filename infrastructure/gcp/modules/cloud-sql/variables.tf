variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "environment" {
  type = string
}

variable "network_self_link" {
  type = string
}

variable "database_tier" {
  type = string
}

variable "availability_type" {
  type    = string
  default = "ZONAL"
}

variable "deletion_protection" {
  type    = bool
  default = true
}
