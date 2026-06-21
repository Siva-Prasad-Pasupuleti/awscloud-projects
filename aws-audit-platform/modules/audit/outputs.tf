output "cloudtrail_name" {
  value = aws_cloudtrail.this.name
}

output "audit_bucket_name" {
  value = aws_s3_bucket.cloudtrail.id
}

output "cloudwatch_log_group" {
  value = aws_cloudwatch_log_group.cloudtrail.name
}

output "cloudtrail_role_arn" {
  value = aws_iam_role.cloudtrail.arn
}

output "config_bucket_name" {
  value = aws_s3_bucket.config.id
}

output "config_role_arn" {
  value = aws_iam_role.config.arn
}

output "config_recorder_name" {
  value = aws_config_configuration_recorder.this.name
}

output "sns_topic_arn" {
  value = aws_sns_topic.config.arn
}
