# General project configuration
variable "project_name" {
  description = "Name of the project"
  type        = string
}

# S3 bucket name
variable "bucket_name" {
  description = "Globally unique name of the S3 bucket"
  type        = string
}