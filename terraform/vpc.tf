
resource "aws_vpc" "employee_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "Employee-VPC"
    Project     = var.project_name
    Environment = var.environment
  }
}
