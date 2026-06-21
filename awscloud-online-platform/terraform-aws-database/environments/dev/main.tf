data "terraform_remote_state" "vpc" {

  backend = "s3"

  config = {
    bucket = "myterraform-02"
    key    = "terraform_state/projects/VPC/dev/terraform.tfstate"
    region = "eu-west-1"
  }
}

data "terraform_remote_state" "platform" {

  backend = "s3"

  config = {
    bucket = "myterraform-02"
    key    = "terraform_state/projects/application/dev/terraform.tfstate"
    region = "eu-west-1"
  }
}


module "secrets" {

  source = "../../modules/secrets-manager"

  project_name = var.project_name

  db_username = var.db_username
}

module "db_subnet_group" {

  source = "../../modules/db-subnet-group"

  project_name = var.project_name

  private_db_subnets = data.terraform_remote_state.vpc.outputs.private_db_subnets
}










module "parameter_group" {

  source = "../../modules/parameter-group"

  project_name = var.project_name
}








module "db_sg" {

  source = "../../modules/db-security-group"

  project_name = var.project_name

  vpc_id = data.terraform_remote_state.vpc.outputs.vpc_id

  app_sg_id = data.terraform_remote_state.platform.outputs.app_sg_id
}








data "aws_secretsmanager_secret_version" "db" {

  secret_id = module.secrets.secret_arn
}




locals {

  db_secret = jsondecode(
    data.aws_secretsmanager_secret_version.db.secret_string
  )
}




module "rds" {

  source = "../../modules/rds"

  project_name = var.project_name

  db_name = var.db_name

  db_username = local.db_secret.username

  db_password = local.db_secret.password

  db_subnet_group_name = module.db_subnet_group.name

  parameter_group_name = module.parameter_group.name

  db_security_group_id = module.db_sg.security_group_id
}


