resource "aws_iam_group_policy_attachment" "readonly" {

  group = aws_iam_group.readonly.name

  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}


resource "aws_iam_group_policy_attachment" "administrators" {

  group = aws_iam_group.administrators.name

  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

resource "aws_iam_policy" "developer_policy" {

  name = "DeveloperPolicy"

  description = "Developer access without IAM administration"

  policy = jsonencode({

    Version = "2012-10-17"

    Statement = [

      {
        Effect = "Allow"

        Action = [
          "ec2:*",
          "ssm:*",
          "cloudwatch:*",
          "logs:*",
          "s3:*"
        ]

        Resource = "*"
      },

      {
        Effect = "Deny"

        Action = [
          "iam:*",
          "organizations:*",
          "account:*"
        ]

        Resource = "*"
      }
    ]
  })
}





resource "aws_iam_group_policy_attachment" "developers" {

  group = aws_iam_group.developers.name

  policy_arn = aws_iam_policy.developer_policy.arn
}



