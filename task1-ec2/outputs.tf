output "instance_id" {
  value = aws_instance.amazon_linux.id
}

output "public_ip" {
  value = aws_instance.amazon_linux.public_ip
}

output "private_ip" {
  value = aws_instance.amazon_linux.private_ip
}

output "ssh_command" {
  value = "ssh -i ~/.ssh/terraform-key ec2-user@${aws_instance.amazon_linux.public_ip}"
}
