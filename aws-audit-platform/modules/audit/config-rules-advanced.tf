#############################################
# DEFAULT SECURITY GROUP CLOSED
#############################################

resource "aws_config_config_rule" "default_sg_closed" {

  name = "vpc-default-security-group-closed"

  source {
    owner             = "AWS"
    source_identifier = "VPC_DEFAULT_SECURITY_GROUP_CLOSED"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}

#############################################
# RDS STORAGE ENCRYPTED
#############################################

resource "aws_config_config_rule" "rds_storage_encrypted" {

  name = "rds-storage-encrypted"

  source {
    owner             = "AWS"
    source_identifier = "RDS_STORAGE_ENCRYPTED"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}

#############################################
# RDS PUBLIC ACCESS DISABLED
#############################################

resource "aws_config_config_rule" "rds_public_access" {

  name = "rds-instance-public-access-check"

  source {
    owner             = "AWS"
    source_identifier = "RDS_INSTANCE_PUBLIC_ACCESS_CHECK"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}

#############################################
# SECRETS MANAGER ROTATION ENABLED
#############################################

resource "aws_config_config_rule" "secrets_rotation" {

  name = "secretsmanager-rotation-enabled"

  source {
    owner             = "AWS"
    source_identifier = "SECRETSMANAGER_ROTATION_ENABLED_CHECK"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]

}

#############################################
# CLOUDTRAIL ENCRYPTION ENABLED
#############################################

resource "aws_config_config_rule" "cloudtrail_encryption" {

  name = "cloudtrail-encryption-enabled"

  source {
    owner             = "AWS"
    source_identifier = "CLOUD_TRAIL_ENCRYPTION_ENABLED"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]

}

#############################################
# S3 SSL ONLY
#############################################

resource "aws_config_config_rule" "s3_ssl_only" {

  name = "s3-bucket-ssl-requests-only"

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_SSL_REQUESTS_ONLY"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}

#############################################
# EC2 MANAGED BY SSM
#############################################

resource "aws_config_config_rule" "ec2_managed_by_ssm" {

  name = "ec2-instance-managed-by-ssm"

  source {
    owner             = "AWS"
    source_identifier = "EC2_INSTANCE_MANAGED_BY_SSM"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}
