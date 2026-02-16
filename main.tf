terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "image" {
  name = var.image
}

resource "docker_container" "containers" {
  count  = var.num_containers
  name   = "terraform-nginx-${count.index + 1}"
  image  = docker_image.image.image_id
  privileged = var.privileged

  ports {
    internal = 80
    external = var.start_port + count.index
  }

  memory = var.container_memory * 1024 * 1024  # MB to bytes
}