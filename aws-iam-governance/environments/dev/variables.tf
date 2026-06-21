variable "aws_region" {
  type = string
}

variable "developers" {
  type = list(string)
}

variable "readonly_users" {
  type = list(string)
}

variable "admin_users" {
  type = list(string)
}
