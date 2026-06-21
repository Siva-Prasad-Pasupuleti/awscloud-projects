resource "aws_sns_topic" "config" {

  name = "${var.project_name}-config-alerts"
}



