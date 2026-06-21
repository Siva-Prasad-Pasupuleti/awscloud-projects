data "terraform_remote_state" "vpc" {

  backend = "s3"

  config = {
    bucket = "myterraform-02"
    key    = "terraform_state/projects/VPC/dev/terraform.tfstate"
    region = "eu-west-1"
  }
}

module "security_groups" {

  source = "../../modules/security-groups"

  project_name = var.project_name

  vpc_id = data.terraform_remote_state.vpc.outputs.vpc_id
}

module "route53" {

  source = "../../modules/route53"

  domain_name = var.domain_name
}

module "acm" {

  source = "../../modules/acm"

  domain_name = var.domain_name

  zone_id = module.route53.zone_id
}



module "efs" {

  source = "../../modules/efs"

  project_name = var.project_name

  private_app_subnets = data.terraform_remote_state.vpc.outputs.private_app_subnets

  efs_sg_id = module.security_groups.efs_sg_id
}



module "s3" {

  source = "../../modules/s3"

  project_name = var.project_name
}







module "vpc_endpoints" {

  source = "../../modules/vpc-endpoints"

  project_name = var.project_name

  region = "eu-west-1"

  vpc_id = data.terraform_remote_state.vpc.outputs.vpc_id

  private_app_subnets = data.terraform_remote_state.vpc.outputs.private_app_subnets

  private_route_table_ids = data.terraform_remote_state.vpc.outputs.private_route_table_ids
}






module "waf" {

  source = "../../modules/waf"

  project_name = var.project_name
}







module "alb" {

  source = "../../modules/alb"

  project_name = var.project_name

  vpc_id = data.terraform_remote_state.vpc.outputs.vpc_id

  public_subnets = data.terraform_remote_state.vpc.outputs.public_subnets

  alb_sg_id = module.security_groups.alb_sg_id

  certificate_arn = module.acm.certificate_arn

  log_bucket_name = module.s3.bucket_name

  web_acl_arn = module.waf.web_acl_arn
}









module "portal_dns" {

  source = "../../modules/alb-alias"

  zone_id = module.route53.zone_id

  domain_name = var.domain_name

  alb_dns_name = module.alb.alb_dns_name

  alb_zone_id = module.alb.alb_zone_id
}
