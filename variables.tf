variable "project_name" {}
variable "vpc_cidr" {}
variable "azs" { type = list(string) }
variable "public_subnet_cidrs" { type = list(string) }
variable "private_subnet_cidrs" { type = list(string) }
variable "cluster_name" {}

# App variables — now cleanly separated
variable "app_name" {
  description = "Name used across deployment and service"
  default     = "vijay"
}

variable "app_replicas" {
  description = "Number of pod replicas"
  default     = 2
}

variable "container_image" {
  description = "Full container image URI (e.g. ECR URL)"
}

variable "container_port" {
  description = "Port the container listens on"
  default     = 9000
}
