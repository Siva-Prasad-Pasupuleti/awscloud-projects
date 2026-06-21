
resource "aws_iam_policy" "secret_read_access" {

  name = "${var.project_name}-secret-read-access"

  policy = jsonencode({

    Version = "2012-10-17"

    Statement = [

      {
        Effect = "Allow"

        Action = [
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret"
        ]

        Resource = "*"
      },

      {
        Effect = "Allow"

        Action = [
          "kms:Decrypt"
        ]

        Resource = [
          aws_kms_key.secrets.arn
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "ec2_secret_access" {

  role = "EC2SSMRole"

  policy_arn = aws_iam_policy.secret_read_access.arn
}




resource "aws_iam_role_policy_attachment" "terraform_secret_access" {

  role = "TerraformDeployerRole"

  policy_arn = aws_iam_policy.secret_read_access.arn
}


