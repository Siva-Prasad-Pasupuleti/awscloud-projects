data "aws_caller_identity" "current" {}


resource "aws_s3_bucket" "cloudtrail" {

  bucket = "${var.project_name}-cloudtrail-${data.aws_caller_identity.current.account_id}"
}


resource "aws_s3_bucket_versioning" "cloudtrail" {

  bucket = aws_s3_bucket.cloudtrail.id

  versioning_configuration {
    status = "Enabled"
  }
}


resource "aws_s3_bucket_server_side_encryption_configuration" "cloudtrail" {

  bucket = aws_s3_bucket.cloudtrail.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}


