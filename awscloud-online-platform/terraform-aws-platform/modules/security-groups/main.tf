resource "aws_security_group" "alb" {

  name        = "${var.project_name}-alb-sg"
  description = "ALB Security Group"
  vpc_id      = var.vpc_id

  ingress {

    description = "HTTP"

    from_port = 80
    to_port   = 80

    protocol = "tcp"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  ingress {

    description = "HTTPS"

    from_port = 443
    to_port   = 443

    protocol = "tcp"

    cidr_blocks = [
      "0.0.0.0/0"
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
    Name = "${var.project_name}-alb-sg"
  }
}








resource "aws_security_group" "web" {

  name   = "${var.project_name}-web-sg"
  vpc_id = var.vpc_id

  ingress {

    from_port = 80
    to_port   = 80

    protocol = "tcp"

    security_groups = [
      aws_security_group.alb.id
    ]
  }

  ingress {

    from_port = 443
    to_port   = 443

    protocol = "tcp"

    security_groups = [
      aws_security_group.alb.id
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
    Name = "${var.project_name}-web-sg"
  }
}






resource "aws_security_group" "app" {

  name   = "${var.project_name}-app-sg"
  vpc_id = var.vpc_id

  ingress {

    from_port = 8080
    to_port   = 8080

    protocol = "tcp"

    security_groups = [
      aws_security_group.web.id
    ]
  }

  ingress {

    from_port = 8443
    to_port   = 8443

    protocol = "tcp"

    security_groups = [
      aws_security_group.web.id
    ]
  }


ingress {
  from_port = 8080
  to_port   = 8080
  protocol  = "tcp"

  security_groups = [
    aws_security_group.alb.id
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
    Name = "${var.project_name}-app-sg"
  }
}





resource "aws_security_group" "db" {

  name   = "${var.project_name}-db-sg"
  vpc_id = var.vpc_id

  ingress {

    from_port = 5432
    to_port   = 5432

    protocol = "tcp"

    security_groups = [
      aws_security_group.app.id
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
    Name = "${var.project_name}-db-sg"
  }
}





resource "aws_security_group" "efs" {

  name   = "${var.project_name}-efs-sg"
  vpc_id = var.vpc_id

  ingress {

    from_port = 2049
    to_port   = 2049

    protocol = "tcp"

    security_groups = [
      aws_security_group.web.id
    ]
  }

  ingress {

    from_port = 2049
    to_port   = 2049

    protocol = "tcp"

    security_groups = [
      aws_security_group.app.id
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
    Name = "${var.project_name}-efs-sg"
  }
}





