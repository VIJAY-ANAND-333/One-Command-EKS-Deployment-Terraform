variable "region" { default = "us-east-1" }
variable "cluster_name" { type = string }
variable "app_replicas" { type = number }
variable "container_image" { type = string }
variable "project_name" { type = string }
variable "vpc_cidr" { type = string }
variable "azs" { type = list(string) }
variable "public_subnet_cidrs" { type = list(string) }
variable "private_subnet_cidrs" { type = list(string) }
variable "tags" {
  type    = map(string)
  default = {}
}
