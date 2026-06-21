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



module "builder" {

  source = "../../modules/builder"

  project_name = var.project_name

  subnet_id = data.terraform_remote_state.vpc.outputs.private_app_subnets[0]

  app_sg_id = data.terraform_remote_state.platform.outputs.app_sg_id
}
