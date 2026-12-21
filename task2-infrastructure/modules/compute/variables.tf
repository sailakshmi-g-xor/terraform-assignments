variable "project_name" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "public_key_path" {
  type = string
}

variable "public_subnet_id" {
  type = string
}

variable "private_subnet_id" {
  type = string
}

variable "public_sg_id" {
  type = string
}

variable "private_sg_id" {
  type = string
}

variable "public_instance_count" {
  type    = number
  default = 1
}

variable "private_instance_count" {
  type    = number
  default = 1
}
