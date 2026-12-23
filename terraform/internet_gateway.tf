
resource "aws_internet_gateway" "employee_igw" {
  vpc_id = aws_vpc.employee_vpc.id

  tags = {
    Name        = "Employee-IGW"
    Project     = var.project_name
    Environment = var.environment
  }
}
