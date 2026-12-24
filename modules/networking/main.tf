resource "aws_vpc" "terra-vpc" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "${var.environment}-terra-vpc"
  }
}
resource "aws_subnet" "terra-subnet" {
  vpc_id     = aws_vpc.terra-vpc.id
  cidr_block = var.subnet_cidr
}
resource "aws_subnet" "terra-subnet2" {
  vpc_id                  = aws_vpc.terra-vpc.id
  cidr_block              = var.public_subnet_2_cidr
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = true
}
resource "aws_route_table_association" "terra-rta2" {
  subnet_id      = aws_subnet.terra-subnet2.id
  route_table_id = aws_route_table.terra-rt.id
}
resource "aws_security_group" "terra-sg" {
  name        = "terra-sg"
  description = "Security group for Terraform instance"
  vpc_id      = aws_vpc.terra-vpc.id
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_route_table" "terra-rt" {
  vpc_id = aws_vpc.terra-vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.terra-igw.id
  }
}
resource "aws_route_table_association" "terra-rta" {
  subnet_id      = aws_subnet.terra-subnet.id
  route_table_id = aws_route_table.terra-rt.id
}
resource "aws_internet_gateway" "terra-igw" {
  vpc_id = aws_vpc.terra-vpc.id
}
