variable "project_name" {
  description = "Project name"
  type        = string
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
