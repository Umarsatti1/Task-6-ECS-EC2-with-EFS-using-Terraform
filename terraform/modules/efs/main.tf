resource "aws_efs_file_system" "efs" {
  creation_token = var.token
  encrypted      = true

  tags = {
    Name = var.efs_name
  }
}

resource "aws_efs_mount_target" "efs_mount" {
  for_each = {
    Private-Subnet-A = var.private_subnet_ids[0]
    Private-Subnet-B = var.private_subnet_ids[1]
  }

  file_system_id  = aws_efs_file_system.efs.id
  subnet_id       = each.value
  security_groups = [var.private_sg_id]
}