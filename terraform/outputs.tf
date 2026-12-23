output "vpc_id" {
  description = "Employee VPC ID"
  value       = data.aws_vpc.employee_vpc.id
}

output "vpc_cidr" {
  description = "Employee VPC CIDR"
  value       = data.aws_vpc.employee_vpc.cidr_block
}

output "internet_gateway_id" {
  description = "Employee Internet Gateway ID"
  value       = aws_internet_gateway.employee_igw.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value = [
    aws_subnet.public_subnet_1.id,
    aws_subnet.public_subnet_2.id
  ]
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value = [
    aws_subnet.private_db_subnet_1.id,
    aws_subnet.private_db_subnet_2.id,
    aws_subnet.private_app_subnet_1.id
  ]
}

output "web_security_group_id" {
  description = "Web Security Group ID"
  value       = aws_security_group.web_sg.id
}

output "app_security_group_id" {
  description = "Application Security Group ID"
  value       = aws_security_group.app_sg.id
}

output "db_security_group_id" {
  description = "Database Security Group ID"
  value       = aws_security_group.db_sg.id
}

output "alb_security_group_id" {
  description = "Load Balancer Security Group ID"
  value       = aws_security_group.alb_sg.id
}