data "terraform_remote_state" "platform" {

  backend = "s3"

  config = {
    bucket = "myterraform-02"

    key = "terraform_state/projects/application/dev/terraform.tfstate"

    region = "eu-west-1"
  }
}



module "apache_asg" {

  source = "../../modules/apache-asg"

  project_name = var.project_name

  private_app_subnets = data.terraform_remote_state.platform.outputs.private_app_subnets

  web_sg_id = data.terraform_remote_state.platform.outputs.web_sg_id

  target_group_arn = data.terraform_remote_state.platform.outputs.target_group_arn

  efs_id = data.terraform_remote_state.platform.outputs.efs_id

  internal_alb_dns = data.terraform_remote_state.platform.outputs.alb_dns_name
}
