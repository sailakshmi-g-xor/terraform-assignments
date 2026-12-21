output "public_instance_ids" {
  value = aws_instance.public[*].id
}

output "public_instance_ips" {
  value = aws_instance.public[*].public_ip
}

output "public_instance_private_ips" {
  value = aws_instance.public[*].private_ip
}

output "private_instance_ids" {
  value = aws_instance.private[*].id
}

output "private_instance_ips" {
  value = aws_instance.private[*].private_ip
}

output "ami_id" {
  value = data.aws_ami.amazon_linux.id
}
