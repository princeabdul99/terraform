resource "docker_image" "cadvisor" {
  name = "gcr.io/cadvisor/cadvisor:v0.49.1"
}

resource "docker_container" "cadvisor" {
  name = "airflow-cadvisor"
  image = docker_image.cadvisor.image_id
  restart = "unless-stopped"

  networks_advanced {
    name = docker_network.airflow.name
  }

  ports {
    internal = 8080
    external = 8081
  }

  volumes {
    host_path = "/"
    container_path = "/rootfs"
    read_only = true
  }

  volumes {
    host_path = "/var/run"
    container_path = "/var/run"
    read_only = true
  }

  volumes {
    host_path = "/sys"
    container_path = "/sys"
    read_only = true
  }

  volumes {
    host_path = "/var/lib/docker"
    container_path = "/var/lib/docker"
    read_only = true
  }
}