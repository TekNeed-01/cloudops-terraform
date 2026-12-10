# AWS Region
variable "aws_region" {
  description = "AWS region where the infrastructure will be deployed"
  type        = string
}

# General project configuration
variable "project_name" {
  description = "Name of the AWS CloudOps project"
  type        = string
}


################# VPC configuration ################

# VPC CIDR configuration
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

# Public subnet configuration
variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
}

# Private subnet configuration
variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
}

# Public subnet names
variable "public_subnet_names" {
  description = "Names of the public subnets"
  type        = list(string)
}

# Private subnet names
variable "private_subnet_names" {
  description = "Names of the private subnets"
  type        = list(string)
}

# NAT Gateway configuration
variable "enable_nat_gateway" {
  description = "Whether to create a NAT Gateway"
  type        = bool
}


################# S3 configuration ################

# S3 bucket name
variable "bucket_name" {
  description = "Globally unique name of the S3 bucket"
  type        = string
}


################# IAM configuration ################

# AWS Systems Manager managed policy ARN
variable "ssm_managed_policy_arn" {
  description = "ARN of the AWS managed policy for Systems Manager access"
  type        = string
}



################# Security Groups configuration ################

# ALB inbound CIDR configuration
variable "alb_ingress_cidrs" {
  description = "CIDR ranges allowed to access the Application Load Balancer"
  type        = list(string)
}



################# EC2 configuration ################

# EC2 instance type
variable "web_instance_type" {
  description = "EC2 instance type for the CloudOps web servers"
  type        = string
}

# EC2 root volume size
variable "web_root_volume_size_gb" {
  description = "Root EBS volume size for the CloudOps web servers in GiB"
  type        = number
}



################# ALB configuration ################

# ALB listener port
variable "alb_listener_port" {
  description = "Port on which the ALB listens for incoming HTTP requests"
  type        = number
}

# Web server target port
variable "web_server_port" {
  description = "Port on which the EC2 web servers receive HTTP traffic"
  type        = number
}

# ALB health check path
variable "alb_health_check_path" {
  description = "HTTP path used by the ALB to check web server health"
  type        = string
}