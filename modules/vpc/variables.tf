# General project configuration
variable "project_name" {
  description = "Name of the project"
  type        = string
}

# VPC configuration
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

  validation {
    condition     = length(var.public_subnet_names) == length(var.public_subnet_cidrs)
    error_message = "The number of public subnet names must match the number of public subnet CIDR blocks."
  }
}

# Private subnet names
variable "private_subnet_names" {
  description = "Names of the private subnets"
  type        = list(string)

  validation {
    condition     = length(var.private_subnet_names) == length(var.private_subnet_cidrs)
    error_message = "The number of private subnet names must match the number of private subnet CIDR blocks."
  }
}

# NAT Gateway configuration
variable "enable_nat_gateway" {
  description = "Whether to create a NAT Gateway"
  type        = bool
}