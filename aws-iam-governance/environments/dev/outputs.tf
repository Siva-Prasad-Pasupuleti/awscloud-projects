output "developer_users" {
  value = module.iam.developer_users
}

output "readonly_users" {
  value = module.iam.readonly_users
}

output "admin_users" {
  value = module.iam.admin_users
}
