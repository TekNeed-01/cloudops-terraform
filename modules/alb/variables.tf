# General project configuration
variable "project_name" {
  description = "Name of the project"
  type        = string
}

# VPC ID
variable "vpc_id" {
  description = "ID of the VPC containing the target EC2 instances"
  type        = string
}

# Public subnet IDs
variable "public_subnet_ids" {
  description = "IDs of the public subnets used by the ALB"
  type        = list(string)
}

# ALB security group ID
variable "alb_security_group_id" {
  description = "ID of the security group attached to the ALB"
  type        = string
}

# EC2 target instance IDs
variable "target_instance_ids" {
  description = "IDs of the EC2 instances registered with the target group"
  type        = list(string)
}

# ALB listener port
variable "listener_port" {
  description = "Port on which the ALB listens for incoming requests"
  type        = number
}

# Web server target port
variable "target_port" {
  description = "Port on which the web servers receive traffic"
  type        = number
}

# Target group health check path
variable "health_check_path" {
  description = "HTTP path used by the ALB to check web server health"
  type        = string
}