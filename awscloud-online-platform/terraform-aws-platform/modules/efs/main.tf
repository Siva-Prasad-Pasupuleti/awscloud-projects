resource "aws_efs_file_system" "this" {

  encrypted = true

  throughput_mode = "elastic"

  tags = {
    Name = "${var.project_name}-efs"
  }
}

resource "aws_efs_mount_target" "this" {

  count = length(var.private_app_subnets)

  file_system_id = aws_efs_file_system.this.id

  subnet_id = var.private_app_subnets[count.index]

  security_groups = [
    var.efs_sg_id
  ]
}
