# General project configuration
variable "project_name" {
  description = "Name of the project"
  type        = string
}

# VPC ID
variable "vpc_id" {
  description = "ID of the VPC where the security groups will be created"
  type        = string
}

# ALB inbound CIDR configuration
variable "alb_ingress_cidrs" {
  description = "CIDR ranges allowed to access the Application Load Balancer"
  type        = list(string)
}