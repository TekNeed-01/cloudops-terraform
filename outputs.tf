################# VPC outputs ################

# Output the VPC ID
output "vpc_id" {
  description = "CloudOps VPC ID"
  value       = module.vpc.vpc_id
}

# Output public subnet IDs
output "public_subnet_ids" {
  description = "CloudOps public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

# Output private subnet IDs
output "private_subnet_ids" {
  description = "CloudOps private subnet IDs"
  value       = module.vpc.private_subnet_ids
}

# Output Availability Zones
output "availability_zones" {
  description = "Availability Zones used by CloudOps"
  value       = module.vpc.availability_zones
}

# Output NAT Gateway ID
output "nat_gateway_id" {
  description = "CloudOps NAT Gateway ID"
  value       = module.vpc.nat_gateway_id
}


################# S3 outputs ################

# Output the S3 bucket name
output "s3_bucket_name" {
  description = "Name of the CloudOps S3 bucket"
  value       = module.s3.bucket_name
}

# Output the S3 bucket ARN
output "s3_bucket_arn" {
  description = "ARN of the CloudOps S3 bucket"
  value       = module.s3.bucket_arn
}


################# IAM outputs ################

# Output the EC2 IAM role ARN
output "ec2_role_arn" {
  description = "ARN of the EC2 IAM role"
  value       = module.iam.ec2_role_arn
}

# Output the EC2 IAM role name
output "ec2_role_name" {
  description = "Name of the EC2 IAM role"
  value       = module.iam.ec2_role_name
}

# Output the EC2 IAM instance profile name
output "instance_profile_name" {
  description = "Name of the EC2 IAM instance profile"
  value       = module.iam.instance_profile_name
}

# Output the EC2 IAM instance profile ARN
output "instance_profile_arn" {
  description = "ARN of the EC2 IAM instance profile"
  value       = module.iam.instance_profile_arn
}



################# EC2 outputs ################

# Output EC2 instance IDs
output "ec2_instance_ids" {
  description = "IDs of the CloudOps EC2 web servers"
  value       = module.ec2.instance_ids
}

# Output EC2 private IP addresses
output "ec2_private_ips" {
  description = "Private IP addresses of the CloudOps web servers"
  value       = module.ec2.private_ips
}

# Output EC2 private DNS names
output "ec2_private_dns_names" {
  description = "Private DNS names of the CloudOps web servers"
  value       = module.ec2.private_dns_names
}

# Output EC2 availability zones
output "ec2_availability_zones" {
  description = "Availability Zones containing the CloudOps web servers"
  value       = module.ec2.availability_zones
}


################# Security Groups outputs ################

# Output the ALB security group ID
output "alb_security_group_id" {
  description = "ID of the CloudOps ALB security group"
  value       = module.security_groups.alb_security_group_id
}

# Output the ALB security group name
output "alb_security_group_name" {
  description = "Name of the CloudOps ALB security group"
  value       = module.security_groups.alb_security_group_name
}

# Output the web security group ID
output "web_security_group_id" {
  description = "ID of the CloudOps web server security group"
  value       = module.security_groups.web_security_group_id
}

# Output the web security group name
output "web_security_group_name" {
  description = "Name of the CloudOps web server security group"
  value       = module.security_groups.web_security_group_name
}


################# ALB outputs ################

# Output the ALB ID
output "alb_id" {
  description = "ID of the CloudOps Application Load Balancer"
  value       = module.alb.alb_id
}

# Output the ALB ARN
output "alb_arn" {
  description = "ARN of the CloudOps Application Load Balancer"
  value       = module.alb.alb_arn
}

# Output the ALB DNS name
output "alb_dns_name" {
  description = "DNS name of the CloudOps Application Load Balancer"
  value       = module.alb.alb_dns_name
}

# Output the ALB hosted zone ID
output "alb_zone_id" {
  description = "Hosted zone ID of the CloudOps Application Load Balancer"
  value       = module.alb.alb_zone_id
}

# Output the target group ARN
output "target_group_arn" {
  description = "ARN of the CloudOps web target group"
  value       = module.alb.target_group_arn
}

# Output the target group name
output "target_group_name" {
  description = "Name of the CloudOps web target group"
  value       = module.alb.target_group_name
}