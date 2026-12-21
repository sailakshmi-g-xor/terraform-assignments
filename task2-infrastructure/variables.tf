variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "subnets" {
  description = "Subnet configurations"

  type = map(object({
    cidr_block        = string
    availability_zone = string
    public            = bool
  }))
}

variable "allowed_ssh_cidr" {
  description = "Authorized public IP for SSH"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "public_key_path" {
  description = "SSH public key path"
  type        = string
}

variable "public_instance_count" {
  description = "Number of public EC2 instances"
  type        = number
  default     = 1
}

variable "private_instance_count" {
  description = "Number of private EC2 instances"
  type        = number
  default     = 1
}
