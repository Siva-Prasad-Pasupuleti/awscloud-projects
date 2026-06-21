resource "aws_kms_key" "secrets" {

  description = "KMS key for Secrets Manager"

  enable_key_rotation = true

  deletion_window_in_days = 7

  policy = data.aws_iam_policy_document.kms_policy.json

  tags = {
    Name = "${var.project_name}-kms"
  }
}

resource "aws_kms_alias" "secrets" {

  name = "alias/${var.project_name}-secrets"

  target_key_id = aws_kms_key.secrets.key_id
}
