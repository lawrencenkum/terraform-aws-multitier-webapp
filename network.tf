resource "aws_vpc" "custom_VPC" {
  cidr_block           = var.vpc_cidr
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
  cidr_block              = var.public_subnet_cidrs[0]
  availability_zone       = var.availability_zones[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "Public_Subnet1"
  }
}

resource "aws_subnet" "Public_Subnet2" {
  vpc_id                  = aws_vpc.custom_VPC.id
  cidr_block              = var.public_subnet_cidrs[1]
  availability_zone       = var.availability_zones[1]
  map_public_ip_on_launch = true

  tags = {
    Name = "Public_Subnet2"
  }
}

resource "aws_subnet" "Private_Subnet1" {
  vpc_id            = aws_vpc.custom_VPC.id
  cidr_block        = var.private_subnet_cidrs[0]
  availability_zone = var.availability_zones[0]


  tags = {
    Name = "Private_Subnet1"
  }
}

resource "aws_subnet" "Private_Subnet2" {
  vpc_id            = aws_vpc.custom_VPC.id
  cidr_block        = var.private_subnet_cidrs[1]
  availability_zone = var.availability_zones[1]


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

