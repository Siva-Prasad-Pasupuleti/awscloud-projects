variable "vpc_id" {
  type = string
}

variable "private_app_subnets" {
  type = list(string)
}

variable "region" {
  type = string
}

variable "project_name" {
  type = string
}

variable "private_route_table_ids" {
  type = list(string)
}
