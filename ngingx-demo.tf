terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.6.2"
    }
  }
}


provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}

resource "docker_image" "nginxdemo" {
  name = "nginxdemos/hello"
}

resource "docker_container" "ubuntu" {
  name  = "nginxdemo"
  image = docker_image.nginxdemo.name
  ports {
    internal = 80 
    external = 8000
  }
}