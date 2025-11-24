output "vpc_id" {
    description = "VPC ID"
    value       = aws_vpc.main.id
}

output "public_subnets" {
    description = "VPC Public Subnet IDs"
    value       = [for s in aws_subnet.public_subnet : s.id]
}

output "private_subnets" {
    description = "VPC Private Subnet IDs"
    value       = [for s in aws_subnet.private_subnet : s.id]
}

output "alb_sg_id" {
    description = "ALB Security Group ID"
    value       = aws_security_group.alb_sg.id
}

output "ec2_ecs_sg_id" {
    description = "ECS Service Security Group ID"
    value       = aws_security_group.ec2_ecs_sg.id
}

output "efs_sg_id" {
    description = "EFS Private Security Group ID"
    value       = aws_security_group.efs_sg.id
}
