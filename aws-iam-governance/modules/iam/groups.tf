resource "aws_iam_group" "developers" {
  name = "Developers"
}

resource "aws_iam_group" "readonly" {
  name = "ReadOnly"
}

resource "aws_iam_group" "administrators" {
  name = "Administrators"
}
