terraform {
  required_version = ">= 1.6.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "tasks" {
  name = var.network_name
}

resource "terraform_data" "tasks_image" {
  input = var.image_name

  provisioner "local-exec" {
    command     = "docker build -t ${var.image_name} ${abspath(var.project_root)}"
    interpreter = ["PowerShell", "-NoProfile", "-NonInteractive", "-Command"]
  }

  provisioner "local-exec" {
    when        = destroy
    command     = "docker image rm ${self.input}"
    interpreter = ["PowerShell", "-NoProfile", "-NonInteractive", "-Command"]
  }
}

resource "docker_container" "tasks" {
  name       = var.container_name
  image      = var.image_name
  restart    = "unless-stopped"
  depends_on = [terraform_data.tasks_image]

  ports {
    internal = 8080
    external = var.host_port
  }

  networks_advanced {
    name = docker_network.tasks.name
  }
}
