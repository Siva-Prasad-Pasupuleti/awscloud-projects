data "aws_iam_policy_document" "ssl_only" {

  statement {

    sid = "DenyInsecureTransport"

    effect = "Deny"

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    actions = [
      "s3:*"
    ]

    resources = [
      aws_s3_bucket.logs.arn,
      "${aws_s3_bucket.logs.arn}/*"
    ]

    condition {

      test = "Bool"

      variable = "aws:SecureTransport"

      values = [
        "false"
      ]
    }
  }
}

resource "aws_s3_bucket_policy" "ssl_only" {

  bucket = aws_s3_bucket.logs.id

  policy = data.aws_iam_policy_document.ssl_only.json
}
