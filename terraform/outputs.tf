output "application_url" {
  description = "URL for the provisioned Java application."
  value       = "http://localhost:${var.host_port}"
}

output "container_name" {
  description = "Terraform-managed application container."
  value       = docker_container.tasks.name
}

output "network_name" {
  description = "Terraform-managed Docker network."
  value       = docker_network.tasks.name
}
