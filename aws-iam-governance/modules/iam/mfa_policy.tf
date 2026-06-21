data "aws_iam_policy_document" "mfa_enforcement" {

  statement {

    sid = "DenyAllExceptListedIfNoMFA"

    effect = "Deny"

    not_actions = [
      "iam:CreateVirtualMFADevice",
      "iam:EnableMFADevice",
      "iam:GetUser",
      "iam:ListMFADevices",
      "iam:ListVirtualMFADevices",
      "iam:ResyncMFADevice",
      "sts:GetSessionToken"
    ]

    resources = ["*"]

    condition {
      test     = "BoolIfExists"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["false"]
    }
  }
}

resource "aws_iam_policy" "mfa_enforcement" {

  name = "MFA-Enforcement"

  policy = data.aws_iam_policy_document.mfa_enforcement.json
}


resource "aws_iam_group_policy_attachment" "developers_mfa" {

  group = aws_iam_group.developers.name

  policy_arn = aws_iam_policy.mfa_enforcement.arn
}

resource "aws_iam_group_policy_attachment" "readonly_mfa" {

  group = aws_iam_group.readonly.name

  policy_arn = aws_iam_policy.mfa_enforcement.arn
}

resource "aws_iam_group_policy_attachment" "admins_mfa" {

  group = aws_iam_group.administrators.name

  policy_arn = aws_iam_policy.mfa_enforcement.arn
}


