resource "docker_image" "airflow" {
  name = "apache/airflow:2.9.3-python3.11"
}

locals {
  airflow_env = [
    "AIRFLOW__CORE__EXECUTOR=CeleryExecutor",
    "AIRFLOW__CORE__LOAD_EXAMPLES=false",
    "AIRFLOW__CORE__FERNET_KEY=${var.airflow_fernet_key}",
    "AIRFLOW__WEBSERVER__SECRET_KEY=${var.airflow_webserver_secret_key}",
    "AIRFLOW__DATABASE__SQL_ALCHEMY_CONN=postgresql+psycopg2://airflow:airflow@${docker_container.postgres.name}/airflow",
    "AIRFLOW__CELERY__RESULT_BACKEND=db+postgresql://airflow:airflow@${docker_container.postgres.name}/airflow",
    "AIRFLOW__CELERY__BROKER_URL=redis://${docker_container.redis.name}:6379/0"
  ]
}

resource "docker_container" "airflow_init" {
  name = "airflow-init"
  image = docker_image.airflow.image_id
  attach = true
  must_run = false

  depends_on = [docker_container.postgres, docker_container.redis]

  networks_advanced {
    name = docker_network.airflow.name
  }

  env = local.airflow_env

  entrypoint = [ "/bin/bash", "-c" ]
  command = [ 
    "airflow db migrate && airflow users create --username admin --password admin --firstname Admin --lastname User --role Admin --email admin@example.com || true"
   ]

}