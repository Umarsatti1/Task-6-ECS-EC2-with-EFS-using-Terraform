module "vpc" {
    source     = "./modules/vpc"
    vpc_cidr   = var.vpc_cidr
    vpc_name   = var.vpc_name
    igw_name   = var.igw_name
    route_cidr = var.route_cidr
}

module "ecr" {
    source        = "./modules/ecr"
    ecr_repo_name = var.ecr_repo_name
}

module "task_definition" {
    source = "./modules/task_definition"
    task_exec_name       = var.task_exec_name
    efs_policy_name      = var.efs_policy_name
    logs_name            = var.logs_name
    task_definition_name = var.task_definition_name
    volume_name          = var.volume_name
    efs_fs_id            = module.efs.efs_file_system_id
    ecr_repo_url         = module.ecr.ecr_uri
}

module "efs" {
    source             = "./modules/efs"
    private_subnet_ids = module.vpc.private_subnets
    private_sg_id      = module.vpc.efs_sg_id
    token              = var.token
    efs_name           = var.efs_name
}

module "ecs" {
    source              = "./modules/ecs"
    image_id            = var.image_id
    instance_type       = var.instance_type
    key_pair            = var.key_pair
    cluster_name        = var.cluster_name
    service_name        = var.service_name
    container_name      = var.container_name
    public_subnets      = module.vpc.public_subnets
    security_group_id   = module.vpc.ec2_ecs_sg_id
    task_definition_arn = module.task_definition.task_definition_arn
    target_group_arn    = module.alb.target_group_arn
}

module "alb" {
    source                = "./modules/alb"
    vpc_id                = module.vpc.vpc_id
    alb_security_group_id = module.vpc.alb_sg_id
    public_subnets        = module.vpc.public_subnets
    target_group_port     = var.target_group_port
    alb_name              = var.alb_name
    lb_type               = var.lb_type
    tg_name               = var.tg_name
}