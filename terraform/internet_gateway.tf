resource "aws_internet_gateway" "employee_igw" {
  vpc_id = data.aws_vpc.employee_vpc.id

  tags = {
    Name = "Employee-IGW"
  }
}