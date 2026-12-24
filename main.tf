resource "aws_instance" "terra-instance" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.terra-sg.id]
  iam_instance_profile   = aws_iam_instance_profile.terra-profile.name
  subnet_id              = aws_subnet.terra-subnet.id
}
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
resource "aws_iam_role" "terra-iamrole" {
  name = "terra-iamrole"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}
resource "aws_iam_instance_profile" "terra-profile" {
  name = "terra-ec2-profile"
  role = aws_iam_role.terra-iamrole.name
}
resource "aws_eip" "terra-eip" {
  instance   = aws_instance.terra-instance.id
  domain     = "vpc"
  depends_on = [aws_internet_gateway.terra-igw]
}
resource "aws_s3_bucket" "terra-s3-bucket" {
  bucket_prefix = "${var.environment}-terra-s3-bucket-"
}
resource "aws_internet_gateway" "terra-igw" {
  vpc_id = aws_vpc.terra-vpc.id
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
