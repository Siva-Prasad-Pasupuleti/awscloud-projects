#############################################
# ROOT ACCOUNT MFA
#############################################

resource "aws_config_config_rule" "root_mfa_enabled" {

  name = "root-account-mfa-enabled"

  source {
    owner             = "AWS"
    source_identifier = "ROOT_ACCOUNT_MFA_ENABLED"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}

#############################################
# IAM PASSWORD POLICY
#############################################

resource "aws_config_config_rule" "iam_password_policy" {

  name = "iam-password-policy"

  source {
    owner             = "AWS"
    source_identifier = "IAM_PASSWORD_POLICY"
  }

depends_on = [
    aws_config_configuration_recorder_status.this
  ]

}

#############################################
# IAM USERS MFA
#############################################

resource "aws_config_config_rule" "iam_user_mfa" {

  name = "iam-user-mfa-enabled"

  source {
    owner             = "AWS"
    source_identifier = "MFA_ENABLED_FOR_IAM_CONSOLE_ACCESS"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}

#############################################
# CLOUDTRAIL ENABLED
#############################################

resource "aws_config_config_rule" "cloudtrail_enabled" {

  name = "cloudtrail-enabled"

  source {
    owner             = "AWS"
    source_identifier = "CLOUD_TRAIL_ENABLED"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}

#############################################
# CLOUDTRAIL LOG VALIDATION
#############################################

resource "aws_config_config_rule" "cloudtrail_validation" {

  name = "cloudtrail-log-file-validation-enabled"

  source {
    owner             = "AWS"
    source_identifier = "CLOUD_TRAIL_LOG_FILE_VALIDATION_ENABLED"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}

#############################################
# S3 VERSIONING
#############################################

resource "aws_config_config_rule" "s3_versioning" {

  name = "s3-bucket-versioning-enabled"

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_VERSIONING_ENABLED"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}

#############################################
# S3 ENCRYPTION
#############################################

resource "aws_config_config_rule" "s3_encryption" {

  name = "s3-bucket-server-side-encryption-enabled"

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_SERVER_SIDE_ENCRYPTION_ENABLED"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}

#############################################
# S3 PUBLIC READ
#############################################

resource "aws_config_config_rule" "s3_public_read" {

  name = "s3-bucket-public-read-prohibited"

  source {
    owner             = "AWS"
    source_identifier = "S3_BUCKET_PUBLIC_READ_PROHIBITED"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}

#############################################
# INCOMING SSH DISABLED
#############################################

resource "aws_config_config_rule" "incoming_ssh_disabled" {

  name = "incoming-ssh-disabled"

  source {
    owner             = "AWS"
    source_identifier = "INCOMING_SSH_DISABLED"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}

#############################################
# KMS KEY ROTATION
#############################################

resource "aws_config_config_rule" "kms_rotation" {

  name = "kms-key-rotation-enabled"

  source {
    owner             = "AWS"
    source_identifier = "CMK_BACKING_KEY_ROTATION_ENABLED"
  }
depends_on = [
    aws_config_configuration_recorder_status.this
  ]
}
