#output "artifact_registry_uri" {
#  value = module.artifact_registry.repository_uri
#}
#
#output "frontend_url" {
#  value = module.frontend.service_uri
#}
#
#output "backend_url" {
#  value = module.backend.service_uri
#}

output "compute_engine_name" {
  value = module.compute_engine.instance_name
}

output "compute_engine_internal_ip" {
  value = module.compute_engine.internal_ip
}

output "compute_engine_external_ip" {
  value = module.compute_engine.external_ip
}

output "compute_engine_frontend_url" {
  value = module.compute_engine.frontend_url
}

#output "database_connection_name" {
#  value = module.database.instance_connection_name
#}
#
#output "database_private_ip" {
#  value     = module.database.private_ip
#  sensitive = true
#}
