resource "aws_security_group" "endpoint" {

  name = "${var.project_name}-endpoint-sg"

  vpc_id = var.vpc_id

  ingress {

    from_port = 443
    to_port   = 443

    protocol = "tcp"

    cidr_blocks = [
      "10.0.0.0/16"
    ]
  }

  egress {

    from_port = 0
    to_port   = 0

    protocol = "-1"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  tags = {
    Name = "${var.project_name}-endpoint-sg"
  }
}




resource "aws_vpc_endpoint" "ssm" {

  vpc_id = var.vpc_id

  service_name = "com.amazonaws.${var.region}.ssm"

  vpc_endpoint_type = "Interface"

  subnet_ids = var.private_app_subnets

  security_group_ids = [
    aws_security_group.endpoint.id
  ]

  private_dns_enabled = true
}






resource "aws_vpc_endpoint" "ssmmessages" {

  vpc_id = var.vpc_id

  service_name = "com.amazonaws.${var.region}.ssmmessages"

  vpc_endpoint_type = "Interface"

  subnet_ids = var.private_app_subnets

  security_group_ids = [
    aws_security_group.endpoint.id
  ]

  private_dns_enabled = true
}




resource "aws_vpc_endpoint" "ec2messages" {

  vpc_id = var.vpc_id

  service_name = "com.amazonaws.${var.region}.ec2messages"

  vpc_endpoint_type = "Interface"

  subnet_ids = var.private_app_subnets

  security_group_ids = [
    aws_security_group.endpoint.id
  ]

  private_dns_enabled = true
}



resource "aws_vpc_endpoint" "secretsmanager" {

  vpc_id = var.vpc_id

  service_name = "com.amazonaws.${var.region}.secretsmanager"

  vpc_endpoint_type = "Interface"

  subnet_ids = var.private_app_subnets

  security_group_ids = [
    aws_security_group.endpoint.id
  ]

  private_dns_enabled = true
}





resource "aws_vpc_endpoint" "logs" {

  vpc_id = var.vpc_id

  service_name = "com.amazonaws.${var.region}.logs"

  vpc_endpoint_type = "Interface"

  subnet_ids = var.private_app_subnets

  security_group_ids = [
    aws_security_group.endpoint.id
  ]

  private_dns_enabled = true
}



resource "aws_vpc_endpoint" "s3" {

  vpc_id = var.vpc_id

  service_name = "com.amazonaws.${var.region}.s3"

  vpc_endpoint_type = "Gateway"

  route_table_ids = var.private_route_table_ids
}




