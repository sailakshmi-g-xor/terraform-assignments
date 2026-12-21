output "vpc_id" {
  description = "Created VPC ID"
  value       = aws_vpc.main.id
}

output "subnet_ids" {
  description = "Map of subnet names and IDs"

  value = {
    for name, subnet in aws_subnet.subnets :
    name => subnet.id
  }
}

output "internet_gateway_id" {
  value = aws_internet_gateway.main.id
}

output "public_route_table_id" {
  value = aws_route_table.public.id
}

output "private_route_table_id" {
  value = aws_route_table.private.id
}
