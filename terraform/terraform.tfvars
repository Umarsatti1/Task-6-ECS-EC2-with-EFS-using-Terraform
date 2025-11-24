# VPC Variables
vpc_cidr   = "10.0.0.0/16"
vpc_name   = "umar-vpc"
igw_name   = "umar-igw"
route_cidr = "0.0.0.0/0"

# ECR Variables
ecr_repo_name = "nginx-server"

# EFS Variables
token    = "efs-nginx-token"
efs_name = "efs-nginx"

# ECS Variables
image_id       = "ami-0fa3fe0fa7920f68e"
instance_type  = "t3.micro"
key_pair       = "webapp"
cluster_name   = "nginx-ecs-cluster"
service_name   = "nginx-service"
container_name = "nginx"

# Task Definition Variables
task_exec_name       = "task-execution-iam-role-ecs-ec2"
efs_policy_name      = "efs-ecs-permissions-policy"
logs_name            = "/nginx-server-task-definition"
task_definition_name = "task-definition-nginx"
volume_name          = "efs-volume"

# ALB Variables
target_group_port = 80
alb_name          = "nginx-load-balancer"
lb_type           = "application"
tg_name           = "nginx-target-group"