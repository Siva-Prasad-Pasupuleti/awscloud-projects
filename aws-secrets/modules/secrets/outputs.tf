output "kms_key_arn" {
  value = aws_kms_key.secrets.arn
}

output "secret_names" {
  value = keys(aws_secretsmanager_secret.db_password)
}
