terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
      version = "4.5.0"
    }
  }
}

# Configure the docker Provider
provider "docker" {}

# Create a docker image resource
resource "docker_network" "airflow" {
  name     = "airflow_network"
}

