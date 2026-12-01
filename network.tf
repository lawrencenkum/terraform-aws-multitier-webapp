resource "aws_vpc" "custom_VPC" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "custom_VPC"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.custom_VPC.id

  tags = {
    Name = "IGW-custom_VPC"
  }
}

resource "aws_subnet" "Public_Subnet1" {
  vpc_id                  = aws_vpc.custom_VPC.id
  cidr_block              = "10.0.10.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "Public_Subnet1"
  }
}

resource "aws_subnet" "Public_Subnet2" {
  vpc_id                  = aws_vpc.custom_VPC.id
  cidr_block              = "10.0.20.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "Public_Subnet2"
  }
}

resource "aws_subnet" "Private_Subnet1" {
  vpc_id            = aws_vpc.custom_VPC.id
  cidr_block        = "10.0.100.0/24"
  availability_zone = "us-east-1a"


  tags = {
    Name = "Private_Subnet1"
  }
}

resource "aws_subnet" "Private_Subnet2" {
  vpc_id            = aws_vpc.custom_VPC.id
  cidr_block        = "10.0.200.0/24"
  availability_zone = "us-east-1b"


  tags = {
    Name = "Private_Subnet2"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.custom_VPC.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }


  tags = {
    Name = "Public_rt"
  }
}
resource "aws_route_table_association" "public_subnet1" {
  subnet_id      = aws_subnet.Public_Subnet1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_subnet2" {
  subnet_id      = aws_subnet.Public_Subnet2.id
  route_table_id = aws_route_table.public_rt.id
}

