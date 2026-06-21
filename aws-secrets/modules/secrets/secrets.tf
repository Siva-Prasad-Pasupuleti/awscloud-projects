

resource "aws_secretsmanager_secret" "db_password" {

  name = "${var.project_name}-db-password"

  kms_key_id = aws_kms_key.secrets.arn
}



resource "aws_secretsmanager_secret_version" "db_password" {

  secret_id = aws_secretsmanager_secret.db_password.id

  secret_string = random_password.db.result
}






