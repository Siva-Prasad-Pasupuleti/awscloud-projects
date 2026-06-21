output "hosted_zone_id" {
  value = module.route53.zone_id
}

output "name_servers" {
  value = module.route53.name_servers
}

output "certificate_arn" {
  value = module.acm.certificate_arn
}

output "efs_id" {
  value = module.efs.efs_id
}

output "log_bucket_name" {
  value = module.s3.bucket_name
}

output "alb_sg_id" {
  value = module.security_groups.alb_sg_id
}

output "web_sg_id" {
  value = module.security_groups.web_sg_id
}

output "app_sg_id" {
  value = module.security_groups.app_sg_id
}

output "db_sg_id" {
  value = module.security_groups.db_sg_id
}

output "efs_sg_id" {
  value = module.security_groups.efs_sg_id
}





output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "alb_zone_id" {
  value = module.alb.alb_zone_id
}



output "portal_url" {
  value = "https://portal.${var.domain_name}"
}




output "target_group_arn" {
  value = module.alb.target_group_arn
}



output "private_app_subnets" {
  value = data.terraform_remote_state.vpc.outputs.private_app_subnets
}
