variable "environment" {
  description = "The environment for the deployment"
  type        = string
}
variable "ami_id" {
  description = "The AMI ID to use for the EC2 instance"
  type        = string
}
variable "instance_type" {
  description = "The type of EC2 instance to launch"
  type        = string
}
variable "subnet_id" {
  description = "The ID of the subnet to launch the EC2 instance in"
  type        = string
}
variable "sg_id" {
  description = "The ID of the security group to associate with the EC2 instance"
  type        = string
}
variable "bucket_arn" {
  description = "The ARN of the S3 bucket to create"
  type        = string
}
