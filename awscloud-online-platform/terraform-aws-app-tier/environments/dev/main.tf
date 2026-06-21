data "terraform_remote_state" "vpc" {

  backend = "s3"

  config = {

    bucket = "myterraform-02"

    key = "terraform_state/projects/VPC/dev/terraform.tfstate"

    region = "eu-west-1"
  }
}



data "terraform_remote_state" "platform" {

  backend = "s3"

  config = {

    bucket = "myterraform-02"

    key = "terraform_state/projects/application/dev/terraform.tfstate"

    region = "eu-west-1"
  }
}



module "internal_alb" {

  source = "../../modules/internal-alb"

  project_name = var.project_name

  vpc_id = data.terraform_remote_state.vpc.outputs.vpc_id

  private_app_subnets = data.terraform_remote_state.vpc.outputs.private_app_subnets

  alb_sg_id = data.terraform_remote_state.platform.outputs.alb_sg_id
}





module "jboss_asg" {

  source = "../../modules/jboss-asg"

  project_name = var.project_name

  ami_id = "ami-0ac3328768a57af12"

  app_sg_id = data.terraform_remote_state.platform.outputs.app_sg_id

  private_app_subnets = data.terraform_remote_state.vpc.outputs.private_app_subnets

  target_group_arn = module.internal_alb.target_group_arn
}
