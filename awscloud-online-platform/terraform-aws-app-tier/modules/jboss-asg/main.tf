resource "aws_iam_role" "jboss" {

  name = "${var.project_name}-jboss-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "ec2.amazonaws.com"
      }

      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ssm" {

  role       = aws_iam_role.jboss.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "jboss" {

  name = "${var.project_name}-jboss-profile"

  role = aws_iam_role.jboss.name
}







resource "aws_launch_template" "jboss" {

  name_prefix = "${var.project_name}-jboss-"

  image_id = var.ami_id

  instance_type = "t3.small"

  vpc_security_group_ids = [
    var.app_sg_id
  ]

  iam_instance_profile {
    name = aws_iam_instance_profile.jboss.name
  }
  user_data = filebase64("${path.module}/userdata.sh")
  tag_specifications {

    resource_type = "instance"

    tags = {
      Name = "${var.project_name}-jboss"
    }
  }
}




resource "aws_autoscaling_group" "jboss" {

  name = "${var.project_name}-jboss-asg"

  min_size         = 2
  max_size         = 4
  desired_capacity = 2

  vpc_zone_identifier = var.private_app_subnets

  target_group_arns = [
    var.target_group_arn
  ]

  health_check_type = "ELB"

  launch_template {

    id      = aws_launch_template.jboss.id
    version = "$Latest"
  }
  tag {

    key                 = "Name"
    value               = "${var.project_name}-jboss"
    propagate_at_launch = true

}

tag {
  key                 = "Role"
  value               = "wildfly"
  propagate_at_launch = true
}



}


resource "aws_iam_role_policy_attachment" "s3_read" {

  role       = aws_iam_role.jboss.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}
