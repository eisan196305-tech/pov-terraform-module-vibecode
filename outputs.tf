output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = aws_subnet.private[*].id
}

output "nat_gateway_id" {
  description = "NAT Gateway ID"
  value       = aws_nat_gateway.main.id
}

output "public_security_group_id" {
  description = "Public security group ID"
  value       = aws_security_group.public.id
}

output "private_security_group_id" {
  description = "Private security group ID"
  value       = aws_security_group.private.id
}

output "dashboard_instance_id" {
  description = "Dashboard service instance ID"
  value       = aws_instance.dashboard.id
}

output "dashboard_public_ip" {
  description = "Dashboard service public IP"
  value       = aws_instance.dashboard.public_ip
}

output "counting_instance_id" {
  description = "Counting service instance ID"
  value       = aws_instance.counting.id
}

output "counting_private_ip" {
  description = "Counting service private IP"
  value       = aws_instance.counting.private_ip
}
