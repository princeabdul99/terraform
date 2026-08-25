resource "docker_image" "prometheus" {
  name = "prom/prometheus:v2.54.1"
}

resource "docker_container" "prometheus" {
  name = "airflow-prometheus"
  image = docker_image.prometheus.image_id
  restart = "unless-stopped"
  depends_on = [ docker_container.cadvisor ]

  networks_advanced {
    name = docker_network.airflow.name
  }

  ports {
    internal = 9090
    external = 9090
  }

  volumes {
    host_path = "${abspath(path.module)}/prometheus/prometheus.yml"
    container_path = "/etc/prometheus/prometheus.yml"
    read_only = true
  }
}