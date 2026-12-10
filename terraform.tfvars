# AWS Region
aws_region = "eu-north-1"

# General project configuration
project_name = "cloudops"


################# VPC configuration ################

# VPC configuration
vpc_cidr = "10.10.0.0/16"

# Public subnet configuration
public_subnet_cidrs = [
  "10.10.14.0/24",
  "10.10.15.0/24"
]

# Private subnet configuration
private_subnet_cidrs = [
  "10.10.16.0/24",
  "10.10.17.0/24"
]

# Public subnet names
public_subnet_names = [
  "cloudops-pub-sub-a",
  "cloudops-pub-sub-b"
]

# Private subnet names
private_subnet_names = [
  "cloudops-pri-sub-a",
  "cloudops-pri-sub-b"
]

# NAT Gateway configuration
enable_nat_gateway = true


################# S3 configuration ################

# S3 bucket name
bucket_name = "cloudops-portal-terraform-533267195508-eun1"


################# IAM configuration ################

# AWS Systems Manager managed policy ARN
ssm_managed_policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"



################# Security Groups configuration ################

# ALB inbound CIDR configuration
alb_ingress_cidrs = [
  "0.0.0.0/0"
]



################# EC2 configuration ################

# EC2 instance type
web_instance_type = "t3.micro"

# EC2 root volume size in GiB
web_root_volume_size_gb = 8



################# ALB configuration ################

# ALB listener port
alb_listener_port = 80

# Web server target port
web_server_port = 80

# ALB health check path
alb_health_check_path = "/health.html"