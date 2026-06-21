provider "aws" {
  region     = var.region
  access_key = var.access_key
  secret_key = var.secret_key
}



data "aws_subnet" "public_subnet" {

  filter {
    name   = "tag:Name"
    values = ["my-public-subnet"]
  }
}


data "aws_ami" "get_ami" {

  owners      = ["amazon"]
  most_recent = true

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }


}

resource "aws_instance" "ec2_resource" {
  ami                         = data.aws_ami.get_ami.id
  instance_type               = var.tags["Environment"] == "DEV01" ? var.instance_type : "t3.micro"
  associate_public_ip_address = var.public_ip_state
  #subnet_id                  = var.subnet_id
  subnet_id              = data.aws_subnet.public_subnet.id
  vpc_security_group_ids = var.sg

  key_name = var.key_name
  root_block_device {
    volume_size = var.root_vol
  }
  tags = {
    Name = var.tags["Name"]
  }


  lifecycle {
    #create_before_destroy = true
    #ignore_changes = [tags]
    #prevent_destroy = true
  }






}


