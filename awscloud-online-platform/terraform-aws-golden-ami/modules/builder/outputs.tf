output "instance_id" {
  value = aws_instance.builder.id
}

output "private_ip" {
  value = aws_instance.builder.private_ip
}
