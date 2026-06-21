resource "aws_lb" "this" {

  name = "${var.project_name}-alb"

  internal = false

  load_balancer_type = "application"

  security_groups = [
    var.alb_sg_id
  ]

  subnets = var.public_subnets

  enable_deletion_protection = false

/*  access_logs {

    bucket = var.log_bucket_name

    enabled = true
  }
*/
  tags = {
    Name = "${var.project_name}-alb"
  }
}


resource "aws_lb_target_group" "web" {

  name = "${var.project_name}-web"

  port = 80

  protocol = "HTTP"

  vpc_id = var.vpc_id

  health_check {

    enabled = true

    path = "/"

    matcher = "200"

    interval = 30

    timeout = 5

    healthy_threshold = 2

    unhealthy_threshold = 2
  }
}






resource "aws_lb_listener" "http" {

  load_balancer_arn = aws_lb.this.arn

  port = 80

  protocol = "HTTP"

  default_action {

    type = "redirect"

    redirect {

      port = "443"

      protocol = "HTTPS"

      status_code = "HTTP_301"
    }
  }
}




resource "aws_lb_listener" "https" {

  load_balancer_arn = aws_lb.this.arn

  port = 443

  protocol = "HTTPS"

  ssl_policy = "ELBSecurityPolicy-TLS13-1-2-2021-06"

  certificate_arn = var.certificate_arn

  default_action {

    type = "forward"

    target_group_arn = aws_lb_target_group.web.arn
  }
}







resource "aws_wafv2_web_acl_association" "this" {

  resource_arn = aws_lb.this.arn

  web_acl_arn = var.web_acl_arn
}





