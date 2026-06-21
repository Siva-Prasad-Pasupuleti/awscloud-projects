output "endpoint_sg_id" {
  value = aws_security_group.endpoint.id
}

output "ssm_endpoint_id" {
  value = aws_vpc_endpoint.ssm.id
}
