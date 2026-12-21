# Fetch existing VPC
data "aws_vpc" "existing" {
  id = var.vpc_id
}

# Fetch existing subnet
data "aws_subnet" "existing" {
  id = var.subnet_id
}

# Fetch Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

# Register SSH public key
resource "aws_key_pair" "terraform_key" {
  key_name   = "terraform-task1-key"
  public_key = file(pathexpand(var.public_key_path))
}

# Create security group
resource "aws_security_group" "ec2_sg" {
  name        = "terraform-task1-sg"
  description = "Allow restricted SSH access"
  vpc_id      = data.aws_vpc.existing.id

  ingress {
    description = "SSH from authorized IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "terraform-task1-sg"
  }
}

# Create Amazon Linux EC2 instance
resource "aws_instance" "amazon_linux" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  subnet_id                   = data.aws_subnet.existing.id
  associate_public_ip_address = true

  key_name = aws_key_pair.terraform_key.key_name

  vpc_security_group_ids = [
    aws_security_group.ec2_sg.id
  ]

  root_block_device {
    volume_size           = 8
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  metadata_options {
    http_tokens = "required"
  }

  lifecycle {
    precondition {
      condition     = data.aws_subnet.existing.vpc_id == data.aws_vpc.existing.id
      error_message = "The subnet must belong to the selected VPC."
    }
  }

  tags = {
    Name      = var.instance_name
    ManagedBy = "Terraform"
  }
}
