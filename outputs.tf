output "vpc_id" {
  description = "ID of the custom VPC"
  value       = aws_vpc.custom_VPC.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = [aws_subnet.Public_Subnet1.id, aws_subnet.Public_Subnet2.id]
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = [aws_subnet.Private_Subnet1.id, aws_subnet.Private_Subnet2.id]
}

output "internet_gateway_id" {
  description = "ID of the internet gateway"
  value       = aws_internet_gateway.igw.id
}