# Tfvars variables
variable "image_id" {
    type = string
}

variable "instance_type" {
    type = string
}

variable "key_pair" {
    type = string
}

variable "cluster_name" {
    type = string
}

variable "service_name" {
    type = string
}

variable "container_name" {
    type = string
}

# Attribute
variable "target_group_arn" {
    type = string
}

# Reference variables
variable "security_group_id" {
    type = string
}

variable "public_subnets" {
    type = any
}

variable "task_definition_arn" {
    type = string
}
