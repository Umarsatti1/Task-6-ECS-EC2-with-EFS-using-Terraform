# VPC Variables
variable "vpc_cidr" {
    type        = string
    description = "VPC CIDR block value"
}

variable "vpc_name" {
    type        = string
    description = "VPC name"
}

variable "igw_name" {
    type        = string
    description = "Internet gateway name"
}

variable "route_cidr" {
    type = string
    description = "IGW and NAT route CIDR"
}

# ECR Variables
variable "ecr_repo_name" {
    type        = string
    description = "ECR private repository name"
}

# EFS Variables
variable "token" {
    type        = string
    description = "EFS Creation token name"
}

variable "efs_name" {
    type        = string
    description = "File system name"
}

# ECS Variables

variable "image_id" {
    type        = string
    description = "AMI ID of Amazon Linux 2023 in us-east-1 region"
}

variable "instance_type" {
    type        = string
    description = "EC2 Instance type"
}

variable "key_pair" {
    type        = string
    description = "EC2 instance key pair for SSH"
}

variable "cluster_name" {
    type        = string
    description = "ECS Cluster name"
}

variable "service_name" {
    type        = string
    description = "ECS cluster service name"
}

variable "container_name" {
    type        = string
    description = "ECS Service container name"
}

# Task Definition Variables

variable "task_exec_name" {
  type        = string
  description = "Task execution IAM role name"
}

variable "efs_policy_name" {
  type        = string
  description = "Custom ECS permissions policy for EFS"
}

variable "logs_name" {
  type        = string
  description = "Task definition CloudWatch Log group"
}

variable "task_definition_name" {
  type        = string
  description = "ECS Task definition name"
}

variable "volume_name" {
  type        = string
  description = "ECS container volume name"
}

# ALB Variables

variable "target_group_port" {
    type        = number
    description = "Target group HTTP port number"
}

variable "alb_name" {
    type        = string
    description = "Application load balancer name"
}

variable "lb_type" {
    type        = string
    description = "Load balancer type"
}

variable "tg_name" {
    type = string
}