locals {
  dags_path = "${var.dags_root}/dags"
  plugins_path = "${var.dags_root}/plugins"
  logs_path = "${var.dags_root}/logs"
}

resource "docker_container" "airflow_webserver" {
  name = "airflow-webserver"
  image = docker_image.airflow.image_id
  restart = "unless-stopped"
  command = ["webserver"]
  depends_on = [ docker_container.airflow_init ]

  networks_advanced {
    name = docker_network.airflow.name
  }

  env = local.airflow_env

  ports {
    internal = 8080
    external = 8080
  }

  volumes {
    host_path = local.dags_path
    container_path = "/opt/airflow/dags"
  }

  volumes {
    host_path = local.plugins_path
    container_path = "/opt/airflow/plugins"
  }
  volumes {
    host_path = local.logs_path
    container_path = "/opt/airflow/logs"
  }
}

resource "docker_container" "airflow_scheduler" {
  name = "airflow-scheduler"
  image = docker_image.airflow.image_id
  restart = "unless-stopped"
  command = ["scheduler"]
  depends_on = [ docker_container.airflow_init ]

  networks_advanced {
    name = docker_network.airflow.name
  }

  env = local.airflow_env

  volumes {
    host_path = local.dags_path
    container_path = "/opt/airflow/dags"
  }

  volumes {
    host_path = local.plugins_path
    container_path = "/opt/airflow/plugins"
  }
  volumes {
    host_path = local.logs_path
    container_path = "/opt/airflow/logs"
  }
}

resource "docker_container" "airflow_triggerer" {
  name = "airflow-triggerer"
  image = docker_image.airflow.image_id
  restart = "unless-stopped"
  command = ["triggerer"]
  depends_on = [ docker_container.airflow_init ]

  networks_advanced {
    name = docker_network.airflow.name
  }

  env = local.airflow_env

  volumes {
    host_path = local.dags_path
    container_path = "/opt/airflow/dags"
  }

  volumes {
    host_path = local.plugins_path
    container_path = "/opt/airflow/plugins"
  }
  volumes {
    host_path = local.logs_path
    container_path = "/opt/airflow/logs"
  }
}

resource "docker_container" "airflow_worker" {
  name = "airflow-worker"
  image = docker_image.airflow.image_id
  restart = "unless-stopped"
  command = ["celery", "worker"]
  depends_on = [ docker_container.airflow_init ]

  networks_advanced {
    name = docker_network.airflow.name
  }

  env = local.airflow_env

  volumes {
    host_path = local.dags_path
    container_path = "/opt/airflow/dags"
  }

  volumes {
    host_path = local.plugins_path
    container_path = "/opt/airflow/plugins"
  }
  volumes {
    host_path = local.logs_path
    container_path = "/opt/airflow/logs"
  }
}