resource "docker_image" "redis" {
    name = "redis:7-alpine"
}

resource "docker_container" "redis" {
    name = "airflow-redis"
    image = docker_image.redis.image_id
    restart = "unless-stopped"

    networks_advanced {
        name = docker_network.airflow.name
    }
}