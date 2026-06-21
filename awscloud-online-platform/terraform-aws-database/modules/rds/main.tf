resource "aws_db_instance" "postgres" {

  identifier = "${var.project_name}-postgres"

  engine         = "postgres"
  engine_version = "17.10"

  instance_class = "db.t3.micro"

  allocated_storage = 20
  storage_type      = "gp3"

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  db_subnet_group_name   = var.db_subnet_group_name
  parameter_group_name   = var.parameter_group_name
  vpc_security_group_ids = [var.db_security_group_id]

  publicly_accessible = false

  storage_encrypted = true

  backup_retention_period = 1

  multi_az = false

  deletion_protection = false

  skip_final_snapshot = true

  tags = {
    Name = "${var.project_name}-postgres"
  }
}
