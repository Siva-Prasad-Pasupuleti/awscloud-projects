output "db_subnet_group_name" {
  value = module.db_subnet_group.name
}

output "secret_arn" {
  value = module.secrets.secret_arn
}

output "secret_name" {
  value = module.secrets.secret_name
}


output "parameter_group_name" {
  value = module.parameter_group.name
}


output "db_security_group_id" {
  value = module.db_sg.security_group_id
}


output "db_endpoint" {
  value = module.rds.endpoint
}

output "db_instance_id" {
  value = module.rds.db_instance_id
}
