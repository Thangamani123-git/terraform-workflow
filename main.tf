resource "aws_instance" "terra-instance" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.terra-subnet.id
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
resource "aws_eip" "terra-eip" {
  instance = aws_instance.terra-instance.id
  domain   = "vpc"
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
