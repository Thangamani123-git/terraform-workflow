variable "environment" {
  description = "The environment for the deployment"
  type        = string
}
variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}
variable "subnet_cidr" {
  description = "The CIDR block for the subnet"
  type        = string
}
variable "public_subnet_2_cidr" {
  description = "The CIDR block for the second public subnet"
  type        = string
}
