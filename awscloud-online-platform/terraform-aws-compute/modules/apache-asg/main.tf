data "aws_ami" "rhel9" {

  most_recent = true

  owners = ["309956199498"]

  filter {
    name = "name"

    values = [
      "RHEL-9*"
    ]
  }

  filter {
    name = "architecture"

    values = [
      "x86_64"
    ]
  }
}




resource "aws_iam_role" "web" {

  name = "${var.project_name}-apache-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })
}


resource "aws_iam_role_policy_attachment" "ssm" {

  role = aws_iam_role.web.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}


resource "aws_iam_role_policy_attachment" "cw" {

  role = aws_iam_role.web.name

  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
}


resource "aws_iam_instance_profile" "web" {

  name = "${var.project_name}-apache-profile"

  role = aws_iam_role.web.name
}





resource "aws_launch_template" "web" {

  name_prefix = "${var.project_name}-apache-"

  image_id = data.aws_ami.rhel9.id

  instance_type = "t3.small"

  vpc_security_group_ids = [
    var.web_sg_id
  ]

  iam_instance_profile {
    name = aws_iam_instance_profile.web.name
  }

  user_data = base64encode(
    templatefile(
      "${path.module}/userdata.sh",
      {
        efs_id = var.efs_id
        internal_alb_dns = var.internal_alb_dns
      }
    )
  )

  tag_specifications {

    resource_type = "instance"

    tags = {
      Name = "${var.project_name}-apache"
    }
  }
}




resource "aws_autoscaling_group" "web" {

  name = "${var.project_name}-apache-asg"

  min_size = 1

  max_size = 1

  desired_capacity = 1

  vpc_zone_identifier = var.private_app_subnets

  target_group_arns = [
    var.target_group_arn
  ]

  launch_template {

    id = aws_launch_template.web.id

    version = "$Latest"
  }

  health_check_type = "ELB"

  health_check_grace_period = 300

  tag {

    key = "Name"

    value = "${var.project_name}-apache"

    propagate_at_launch = true
  }
}
