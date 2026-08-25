variable "airflow_fernet_key" {
  description = "Encrypts sensitive data (like connection passwords) in the airflow metadata DB"
  type = string
  sensitive = true
}

variable "airflow_webserver_secret_key" {
  description = "Signs Airflow webserver session cookies"
  type = string
  sensitive = true
}

variable "dags_root" {
  description = "Host folder containing dags/, plugins/, logs/"
  type = string
  default = "D:/"
}

# MinIO variables
variable "minio_root_user" {
  type = string
  default = "minioadmin"
}

variable "minio_root_password" {
  type = string
  default = "minioadmin"
  sensitive = true
}