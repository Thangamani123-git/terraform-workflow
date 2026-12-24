output "vpc_id" {
  value = aws_vpc.terra-vpc.id
}
output "subnet_id" {
  value = aws_subnet.terra-subnet.id
}
output "sg_id" {
  value = aws_security_group.terra-sg.id
}
