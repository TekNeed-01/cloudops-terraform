# Retrieve the latest Ubuntu Server 24.04 LTS AMI from Canonical
data "aws_ssm_parameter" "ubuntu_ami" {
  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

# Create EC2 web server instances in the private subnets
resource "aws_instance" "web" {
  count = length(var.private_subnet_ids)

  ami           = data.aws_ssm_parameter.ubuntu_ami.value
  instance_type = var.instance_type

  subnet_id                   = var.private_subnet_ids[count.index]
  associate_public_ip_address = false

  # Attach the web server security group
  vpc_security_group_ids = [
    var.web_security_group_id
  ]

  # Attach the EC2 IAM instance profile
  iam_instance_profile = var.instance_profile_name

  # Configure EC2 User Data to install and deploy the website
  user_data = file("${path.module}/user_data.sh.tftpl")

  # Replace the instance if its User Data configuration changes
  user_data_replace_on_change = true

  # Require IMDSv2 for instance metadata access
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  # Configure the root EBS volume
  root_block_device {
    volume_size = var.root_volume_size
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name    = "${var.project_name}-web-${count.index + 1}"
    Project = var.project_name
  }
}