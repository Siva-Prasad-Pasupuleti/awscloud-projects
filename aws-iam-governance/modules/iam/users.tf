resource "aws_iam_user" "developers" {

  for_each = toset(var.developers)

  name = each.value

  force_destroy = true

  tags = {
    Role = "Developer"
  }
}


resource "aws_iam_user" "readonly" {

  for_each = toset(var.readonly_users)

  name = each.value

  force_destroy = true

  tags = {
    Role = "ReadOnly"
  }
}


resource "aws_iam_user" "admins" {

  for_each = toset(var.admin_users)

  name = each.value

  force_destroy = true

  tags = {
    Role = "Administrator"
  }
}
