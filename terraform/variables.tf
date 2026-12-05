variable "project_root" {
  description = "Path from the Terraform directory to the Java project root."
  type        = string
  default     = ".."
}

variable "image_name" {
  description = "Name and tag for the image built from the project Dockerfile."
  type        = string
  default     = "cen4802/tasks:terraform"
}

variable "container_name" {
  description = "Name of the application container managed by Terraform."
  type        = string
  default     = "cen4802-tasks"
}

variable "network_name" {
  description = "Name of the isolated Docker network managed by Terraform."
  type        = string
  default     = "cen4802-tasks-network"
}

variable "host_port" {
  description = "Host port mapped to the application's internal port 8080."
  type        = number
  default     = 8080
}
