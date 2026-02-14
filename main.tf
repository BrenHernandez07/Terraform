terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}

resource "docker_container" "nginx" {
  name  = "nginx-terraform"
  image = "nginx:latest"

ports {
  internal = 80
  external = 8081
}


  volumes {
    host_path      = "C:/Users/Brenda Estefania/Downloads/nginx-terraform/index.html"
    container_path = "/usr/share/nginx/html/index.html"
  }
}
