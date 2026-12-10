# General project configuration
variable "project_name" {
  description = "Name of the project"
  type        = string
}

# Private subnet IDs
variable "private_subnet_ids" {
  description = "IDs of the private subnets where EC2 instances will be deployed"
  type        = list(string)
}

# Web server security group ID
variable "web_security_group_id" {
  description = "ID of the security group attached to the web servers"
  type        = string
}

# EC2 instance profile name
variable "instance_profile_name" {
  description = "Name of the IAM instance profile attached to EC2 instances"
  type        = string
}

# EC2 instance type
variable "instance_type" {
  description = "EC2 instance type for the web servers"
  type        = string
}

# EC2 root volume size
variable "root_volume_size" {
  description = "Size of the EC2 root EBS volume in GB"
  type        = number
}