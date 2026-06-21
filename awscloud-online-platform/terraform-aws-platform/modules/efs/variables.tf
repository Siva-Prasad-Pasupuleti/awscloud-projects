variable "project_name" {
  type = string
}

variable "private_app_subnets" {
  type = list(string)
}

variable "efs_sg_id" {
  type = string
}
