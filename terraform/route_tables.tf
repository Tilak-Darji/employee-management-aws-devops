
# Public Route Table

resource "aws_route_table" "employee_public_rt" {
  vpc_id = aws_vpc.employee_vpc.id

  route {
    cidr_block = "10.0.0.0/16"
    gateway_id = "local"
  }

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.employee_igw.id
  }

  tags = {
    Name = "Employee-public-RT"
  }
}

# Main Route Table

resource "aws_route_table" "employee_main_rt" {
  vpc_id = aws_vpc.employee_vpc.id

  tags = {
    Name = "Employee-main-RT"
  }
}

# Public Subnet Associations

resource "aws_route_table_association" "public_subnet_1" {
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.employee_public_rt.id
}

resource "aws_route_table_association" "public_subnet_2" {
  subnet_id      = aws_subnet.public_subnet_2.id
  route_table_id = aws_route_table.employee_public_rt.id
}
