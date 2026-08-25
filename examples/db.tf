resource "docker_volume" "postgres_data" {
    name = "airflow_postgres_data"
}

resource "docker_image" "postgres" {
    name = "postgres:15"
}

resource "docker_container" "postgres" {
    name = "airflow-postgres"
    image = docker_image.postgres.image_id
    restart = "unless-stopped"

    networks_advanced {
        name = docker_network.airflow.name
    }

    env = [
        "POSTGRES_USER=airflow",
        "POSTGRES_PASSWORD=airflow",
        "POSTGRES_DB=airflow",
    ]

    volumes {
        volume_name = docker_volume.postgres_data.name
        container_path = "/var/lib/postgresql/data"
    }
}