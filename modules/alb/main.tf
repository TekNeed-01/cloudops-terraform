# Create an internet-facing Application Load Balancer
resource "aws_lb" "this" {
  name               = "${var.project_name}-public-alb"
  internal           = false
  load_balancer_type = "application"
  ip_address_type    = "ipv4"

  # Attach the ALB security group
  security_groups = [
    var.alb_security_group_id
  ]

  # Deploy the ALB across both public subnets
  subnets = var.public_subnet_ids

  tags = {
    Name    = "${var.project_name}-public-alb"
    Project = var.project_name
  }
}

# Create a target group for the private EC2 web servers
resource "aws_lb_target_group" "web" {
  name        = "${var.project_name}-web-tg"
  port        = var.target_port
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = var.vpc_id

  # Configure health checks for the web servers
  health_check {
    enabled             = true
    protocol            = "HTTP"
    path                = var.health_check_path
    port                = "traffic-port"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name    = "${var.project_name}-web-tg"
    Project = var.project_name
  }
}

# Register EC2 instances with the target group
resource "aws_lb_target_group_attachment" "web" {
  count = length(var.target_instance_ids)

  target_group_arn = aws_lb_target_group.web.arn
  target_id        = var.target_instance_ids[count.index]
  port             = var.target_port
}

# Create an HTTP listener for the Application Load Balancer
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.this.arn
  port              = var.listener_port
  protocol          = "HTTP"

  # Forward incoming HTTP requests to the web target group
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.web.arn
  }
}