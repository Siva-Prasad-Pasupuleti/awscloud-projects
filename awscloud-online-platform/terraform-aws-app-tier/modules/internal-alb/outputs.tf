output "internal_alb_dns_name" {
  value = aws_lb.this.dns_name
}

output "internal_alb_zone_id" {
  value = aws_lb.this.zone_id
}

output "target_group_arn" {
  value = aws_lb_target_group.jboss.arn
}
