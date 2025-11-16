terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_container" "cv" {
  image = var.docker_image
  name  = "cv_container"

  ports {
    internal = 80
    external = var.external_port
  }
}

