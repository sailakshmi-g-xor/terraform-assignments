variable "project_name" {
  type        = string
  description = "Project name"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "allowed_ssh_cidr" {
  type        = string
  description = "Authorized SSH source CIDR"
}
