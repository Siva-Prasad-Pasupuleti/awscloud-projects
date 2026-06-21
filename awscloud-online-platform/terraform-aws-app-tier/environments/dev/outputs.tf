output "internal_alb_dns_name" {
  value = module.internal_alb.internal_alb_dns_name
}

output "internal_alb_zone_id" {
  value = module.internal_alb.internal_alb_zone_id
}

output "jboss_target_group_arn" {
  value = module.internal_alb.target_group_arn
}

output "jboss_asg_name" {
  value = module.jboss_asg.asg_name
}
