variable "region" {
  description = "Assigning region"
  type        = string
}

variable "access_key" {
  description = "Assigning access_key"
  type        = string
}

variable "secret_key" {
  description = "Assigning Secret_key"
  type        = string
}

#variable "ami_id" {
#  description = "Assigning AMI ID"
#  type        = string
#}

variable "instance_type" {
  description = "Assigning Instance type"
  type        = string
}

variable "tags" {
  description = "Assigning Tags"
  type        = map(string)
}


variable "public_ip_state" {
  description = "Enable Public IP or not"
  type        = bool
}

variable "no_of_instances" {
  description = "How Many instances you want to create"
  type        = number
}





#variable "subnet_id" {
#  description = "subnet_id"
#  type        = string
#}

variable "sg" {
  description = "security_group_ids"
  type        = list(string)
}


variable "key_name" {
  description = "key_name"
  type        = string
}



variable "root_vol" {
  description = "root_volume_size"
  type        = number
}
