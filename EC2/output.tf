output "instance_details" {
  value = {
    ec2_private_ip = aws_instance.ec2_resource.private_ip
    ec2_public_ip  = aws_instance.ec2_resource.public_ip
    tags           = aws_instance.ec2_resource.tags

  }
}
