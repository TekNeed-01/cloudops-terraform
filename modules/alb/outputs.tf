# Output the ALB ID
output "alb_id" {
  description = "ID of the CloudOps Application Load Balancer"
  value       = aws_lb.this.id
}

# Output the ALB ARN
output "alb_arn" {
  description = "ARN of the CloudOps Application Load Balancer"
  value       = aws_lb.this.arn
}

# Output the ALB DNS name
output "alb_dns_name" {
  description = "DNS name of the CloudOps Application Load Balancer"
  value       = aws_lb.this.dns_name
}

# Output the ALB hosted zone ID
output "alb_zone_id" {
  description = "Hosted zone ID of the CloudOps Application Load Balancer"
  value       = aws_lb.this.zone_id
}

# Output the target group ARN
output "target_group_arn" {
  description = "ARN of the CloudOps web target group"
  value       = aws_lb_target_group.web.arn
}

# Output the target group name
output "target_group_name" {
  description = "Name of the CloudOps web target group"
  value       = aws_lb_target_group.web.name
}