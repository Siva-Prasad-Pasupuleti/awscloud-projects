resource "aws_iam_user_group_membership" "developers" {

  for_each = aws_iam_user.developers

  user = each.value.name

  groups = [
    aws_iam_group.developers.name
  ]
}

resource "aws_iam_user_group_membership" "readonly" {

  for_each = aws_iam_user.readonly

  user = each.value.name

  groups = [
    aws_iam_group.readonly.name
  ]
}

resource "aws_iam_user_group_membership" "admins" {

  for_each = aws_iam_user.admins

  user = each.value.name

  groups = [
    aws_iam_group.administrators.name
  ]
}
