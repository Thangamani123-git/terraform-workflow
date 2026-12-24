output "vpc_id" {
  value = aws_vpc.terra-vpc.id
}
output "instance_id" {
  value = aws_instance.terra-instance.id
}
output "elastic_ip" {
  value = aws_eip.terra-eip.public_ip
}
output "application_url" {
  value = "http://${aws_eip.terra-eip.public_ip}"
}
output "s3_bucket_name" {
  value = aws_s3_bucket.terra-s3-bucket.bucket
}
