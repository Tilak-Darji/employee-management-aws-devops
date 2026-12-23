resource "aws_subnet" "public_subnet_1" {
  vpc_id                  = data.aws_vpc.employee_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = false

  tags = {
    Name = "public-subnet-1"
  }
}

resource "aws_subnet" "public_subnet_2" {
  vpc_id                  = data.aws_vpc.employee_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = false

  tags = {
    Name = "public-subnet-2"
  }
}

resource "aws_subnet" "private_db_subnet_1" {
  vpc_id            = data.aws_vpc.employee_vpc.id
  cidr_block        = "10.0.21.0/24"
  availability_zone = "ap-south-1a"

  tags = {
    Name = "private-DB-subnet-1"
  }
}

resource "aws_subnet" "private_app_subnet_1" {
  vpc_id            = data.aws_vpc.employee_vpc.id
  cidr_block        = "10.0.11.0/24"
  availability_zone = "ap-south-1a"

  tags = {
    Name = "private-app-subnet-1"
  }
}

resource "aws_subnet" "private_db_subnet_2" {
  vpc_id            = data.aws_vpc.employee_vpc.id
  cidr_block        = "10.0.5.0/24"
  availability_zone = "ap-south-1b"

  tags = {
    Name = "private-DB-subnet-2"
  }
}