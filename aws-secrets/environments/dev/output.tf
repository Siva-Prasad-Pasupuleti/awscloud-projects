output "kms_key_arn" {
  value = module.secrets.kms_key_arn
}

output "secret_names" {
  value = module.secrets.secret_names
}
