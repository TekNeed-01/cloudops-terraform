# General project configuration
variable "project_name" {
  description = "Name of the project"
  type        = string
}

# AWS Systems Manager managed policy ARN
variable "ssm_managed_policy_arn" {
  description = "ARN of the AWS managed policy for Systems Manager access"
  type        = string
}