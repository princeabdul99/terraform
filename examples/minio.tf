resource "docker_volume" "minio_data" {
  name = "airflow_minio_data"
}

resource "docker_image" "minio" {
  name = "minio/minio:latest"
}

resource "docker_container" "minio" {
  name = "airflow-minio"
  image = docker_image.minio.image_id
  restart = "unless-stopped"
  command = [ "server", "/data", "--console-address", ":9001" ]

  networks_advanced {
    name = docker_network.airflow.name
  }

  env = [ 
    "MINIO_ROOT_USER=${var.minio_root_user}",
    "MINIO_ROOT_PASSWORD=${var.minio_root_password}",
   ]

  ports {
    internal = 9000
    external = 9000
  } 

  ports {
    internal = 9001
    external = 9001
  }

  volumes {
    volume_name = docker_volume.minio_data.name
    container_path = "/data"
  }
}

resource "docker_image" "minio_mc" {
  name = "minio/mc:latest"
}

resource "docker_container" "minio_bootstrap" {
  name = "airflow-minio-bootstrap"
  image = docker_image.minio_mc.image_id
  attach = true
  must_run = false
  depends_on = [ docker_container.minio ]

  networks_advanced {
    name = docker_network.airflow.name
  }

  entrypoint = [ "/bin/sh", "-c" ]
  command = [ 
    "until mc alias set local http://${docker_container.minio.name}:9000 ${var.minio_root_user} ${var.minio_root_password}; do sleep 2; done && mc mb --ignore-existing local/dags && mc mb --ignore-existing local/plugins && mc mb --ignore-existing local/logs && mc mb --ignore-existing local/data"
   ]
}