resource "aws_lb" "this" {

  name = "${var.project_name}-internal-alb"

  internal = true

  load_balancer_type = "application"

  security_groups = [
    var.alb_sg_id
  ]

  subnets = var.private_app_subnets

  enable_deletion_protection = false

  tags = {
    Name = "${var.project_name}-internal-alb"
  }
}



resource "aws_lb_target_group" "jboss" {

  name = "${var.project_name}-jboss"

  port = 8080

  protocol = "HTTP"

  vpc_id = var.vpc_id

  health_check {

    path = "/"

    protocol = "HTTP"

    matcher = "200"

    interval = 30

    timeout = 5

    healthy_threshold = 2

    unhealthy_threshold = 2
  }

  tags = {
    Name = "${var.project_name}-jboss"
  }
}



resource "aws_lb_listener" "http" {

  load_balancer_arn = aws_lb.this.arn

  port = 80

  protocol = "HTTP"

  default_action {

    type = "forward"

    target_group_arn = aws_lb_target_group.jboss.arn
  }
}
