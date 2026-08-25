resource "docker_image" "grafana" {
  name = "grafana/grafana:11.1.4"
}

resource "docker_container" "grafana" {
  name = "airflow-grafana"
  image = docker_image.grafana.image_id
  restart = "unless-stopped"
  depends_on = [ docker_container.prometheus ]

  networks_advanced {
    name = docker_network.airflow.name
  }

  env = [
    "GF_SECURITY_ADMIN_USER=admin",
    "GF_SECURITY_ADMIN_PASSWORD=admin",
    ]

  ports {
    internal = 3000
    external = 3000
  }

  volumes {
    host_path = "${abspath(path.module)}/grafana/provisioning"
    container_path = "/etc/grafana/provisioning"
    read_only = true
  }
}