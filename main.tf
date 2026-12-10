
############### VPC Module call ################
# Create VPC resources
module "vpc" {
  source = "./modules/vpc"

  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  public_subnet_names  = var.public_subnet_names
  private_subnet_names = var.private_subnet_names
  enable_nat_gateway   = var.enable_nat_gateway
}


############### S3 Module call ################
# Create S3 resources
module "s3" {
  source = "./modules/s3"

  project_name = var.project_name
  bucket_name  = var.bucket_name
}



############### IAM Module call ################
# Create IAM resources
module "iam" {
  source = "./modules/iam"

  project_name           = var.project_name
  ssm_managed_policy_arn = var.ssm_managed_policy_arn
}



############### Security Groups Module call ################
# Create Security Groups resources
module "security_groups" {
  source = "./modules/security-groups"

  project_name      = var.project_name
  vpc_id            = module.vpc.vpc_id
  alb_ingress_cidrs = var.alb_ingress_cidrs
}



############### EC2 Module call ################
# Create EC2 web server resources
module "ec2" {
  source = "./modules/ec2"

  project_name          = var.project_name
  private_subnet_ids    = module.vpc.private_subnet_ids
  web_security_group_id = module.security_groups.web_security_group_id
  instance_profile_name = module.iam.instance_profile_name
  instance_type         = var.web_instance_type
  root_volume_size      = var.web_root_volume_size_gb
}


############### ALB Module call ################
# Create Application Load Balancer resources
module "alb" {
  source = "./modules/alb"

  project_name          = var.project_name
  vpc_id                = module.vpc.vpc_id
  public_subnet_ids     = module.vpc.public_subnet_ids
  alb_security_group_id = module.security_groups.alb_security_group_id
  target_instance_ids   = module.ec2.instance_ids
  listener_port         = var.alb_listener_port
  target_port           = var.web_server_port
  health_check_path     = var.alb_health_check_path
}