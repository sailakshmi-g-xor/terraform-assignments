output "vpc_id" {
  value = module.network.vpc_id
}

output "subnet_ids" {
  value = module.network.subnet_ids
}

output "public_security_group_id" {
  value = module.security.public_sg_id
}

output "private_security_group_id" {
  value = module.security.private_sg_id
}

output "public_instance_ids" {
  value = module.compute.public_instance_ids
}

output "public_instance_ips" {
  value = module.compute.public_instance_ips
}

output "private_instance_ids" {
  value = module.compute.private_instance_ids
}

output "private_instance_ips" {
  value = module.compute.private_instance_ips
}

output "ami_id" {
  value = module.compute.ami_id
}

output "public_ssh_command" {
  value = [
    for ip in module.compute.public_instance_ips :
    "ssh -i ~/.ssh/terraform-key ec2-user@${ip}"
  ]
}
