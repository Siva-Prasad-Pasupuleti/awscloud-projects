variable "project_name" {
  type = string
}

variable "private_app_subnets" {
  type = list(string)
}

variable "web_sg_id" {
  type = string
}

variable "target_group_arn" {
  type = string
}

variable "efs_id" {
  type = string
}


variable "internal_alb_dns" {
  type = string
}
