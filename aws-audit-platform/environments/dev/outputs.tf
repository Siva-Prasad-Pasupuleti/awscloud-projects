output "cloudtrail_name" {
  value = module.audit.cloudtrail_name
}

output "audit_bucket_name" {
  value = module.audit.audit_bucket_name
}

output "cloudwatch_log_group" {
  value = module.audit.cloudwatch_log_group
}

output "cloudtrail_role_arn" {
  value = module.audit.cloudtrail_role_arn
}

output "config_bucket_name" {
  value = module.audit.config_bucket_name
}

output "config_role_arn" {
  value = module.audit.config_role_arn
}

output "config_recorder_name" {
  value = module.audit.config_recorder_name
}

output "sns_topic_arn" {
  value = module.audit.sns_topic_arn
}
