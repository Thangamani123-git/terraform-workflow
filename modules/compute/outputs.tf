output "instance_id" {
  value = aws_instance.terra-instance.id
}
output "elastic_ip" {
  value = aws_eip.terra-eip.public_ip
}
