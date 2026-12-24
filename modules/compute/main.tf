resource "aws_instance" "terra-instance" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [var.sg_id]
  iam_instance_profile   = aws_iam_instance_profile.terra-profile.name
  subnet_id              = var.subnet_id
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
}
