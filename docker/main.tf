terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///run/user/1000/docker.sock"
}


variable "container_name" {
    type        = string
    description = "Nama container yang akan dibuat"
}

variable "docker_image" {
  type = string
  description = "nama image docker"
}

variable "external_port" {
  type = number
  description = "External port"
}

variable "internal_port" {
  type = number
  description = "External port"
}

resource "docker_image" "image" {
    name = var.docker_image
}

resource "docker_container" "container" {
    image = var.docker_image
    name = var.container_name

    ports {
      internal = var.internal_port
      external = var.external_port
    }
}
