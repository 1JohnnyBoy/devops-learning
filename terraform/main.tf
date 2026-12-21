terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "site" {
  name         = "ghcr.io/1johnnyboy/mon-site:latest"
  keep_locally = true
}

resource "docker_container" "site" {
  name  = "site-terraform"
  image = docker_image.site.image_id

  ports {
    internal = 80
    external = 8091
    ip       = "127.0.0.1"
  }
}
