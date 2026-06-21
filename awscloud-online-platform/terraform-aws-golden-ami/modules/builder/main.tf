data "aws_ami" "rhel9" {

  most_recent = true

  owners = ["309956199498"]

  filter {
    name   = "name"
    values = ["RHEL-9*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}










resource "aws_instance" "builder" {

  ami           = data.aws_ami.rhel9.id
  instance_type = "t3.small"

  subnet_id = var.subnet_id

  vpc_security_group_ids = [
    var.app_sg_id
  ]

  iam_instance_profile = aws_iam_instance_profile.builder.name

  user_data = <<-EOF
#!/bin/bash

dnf install -y https://s3.amazonaws.com/ec2-downloads-windows/SSMAgent/latest/linux_amd64/amazon-ssm-agent.rpm

systemctl enable amazon-ssm-agent
systemctl restart amazon-ssm-agent
EOF

  tags = {
    Name = "${var.project_name}-wildfly-builder"
  }
}



resource "aws_iam_role" "builder" {

  name = "${var.project_name}-builder-role"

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

  role = aws_iam_role.builder.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}



resource "aws_iam_instance_profile" "builder" {

  name = "${var.project_name}-builder-profile"

  role = aws_iam_role.builder.name
}



