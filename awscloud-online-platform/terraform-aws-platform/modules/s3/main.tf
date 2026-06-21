data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "logs" {

  bucket = "${var.project_name}-platform-logs-${data.aws_caller_identity.current.account_id}"
}

resource "aws_s3_bucket_versioning" "this" {

  bucket = aws_s3_bucket.logs.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_kms_key" "logs" {

  description = "KMS key for platform logs"

  enable_key_rotation = true
}


resource "aws_s3_bucket_server_side_encryption_configuration" "this" {

  bucket = aws_s3_bucket.logs.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
      kms_master_key_id = aws_kms_key.logs.arn
    }
  }
}

resource "aws_s3_bucket_public_access_block" "this" {

  bucket = aws_s3_bucket.logs.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_lifecycle_configuration" "this" {

  bucket = aws_s3_bucket.logs.id

  rule {

    id = "log-retention"

    status = "Enabled"

    expiration {
      days = 90
    }
  }
}




resource "aws_s3_bucket" "artifacts" {

  bucket = "${var.project_name}-app-artifacts-${data.aws_caller_identity.current.account_id}"

  tags = {
    Name = "${var.project_name}-app-artifacts-${data.aws_caller_identity.current.account_id}"
  }
}
