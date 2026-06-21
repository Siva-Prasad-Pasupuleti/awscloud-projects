resource "aws_cloudwatch_log_group" "cloudtrail" {

  name = "/aws/cloudtrail/${var.project_name}"

  retention_in_days = 90
}
