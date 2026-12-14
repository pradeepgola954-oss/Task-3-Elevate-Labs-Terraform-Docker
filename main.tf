
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "npipe:////.//pipe//docker_engine"
}

resource "docker_image" "nginx" {
  name = "nginx:alpine"
}

# Application 1
resource "docker_container" "app1" {
  name  = "elevate-app-1"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8081
  }

  volumes {
    host_path      = abspath("${path.module}/website1.html")
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
  }
}

# Application 2
resource "docker_container" "app2" {
  name  = "elevate-app-2"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8082
  }

  volumes {
    host_path      = abspath("${path.module}/website2.html")
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
  }
}
