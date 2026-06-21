output "developer_users" {
  value = keys(aws_iam_user.developers)
}

output "readonly_users" {
  value = keys(aws_iam_user.readonly)
}

output "admin_users" {
  value = keys(aws_iam_user.admins)
}


