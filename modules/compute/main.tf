resource "aws_instance" "terra-instance" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  vpc_security_group_ids      = [var.sg_id]
  iam_instance_profile        = aws_iam_instance_profile.terra-profile.name
  subnet_id                   = var.subnet_id
  associate_public_ip_address = true
  user_data_replace_on_change = true

  user_data = replace(<<-EOF
  #!/bin/bash
  until (apt-get update && apt-get install -y nginx) || dnf install -y nginx; do
    sleep 10
  done
  for d in /var/www/html /usr/share/nginx/html; do
    [-d $d ] && echo '<h1>My Terraform EC2 Instance</h1><p>Deployed with GitHub Actions</p>' > $d/index.html
  done
  systemctl enable --now nginx
EOF
  , "\r", "")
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
  instance = aws_instance.terra-instance.id
  domain   = "vpc"
}
resource "aws_iam_role_policy" "terra-s3-policy" {
  name = "terra-s3-access"
  role = aws_iam_role.terra-iamrole.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["s3:ListBucket"]
        Resource = var.bucket_arn
      },
      {
        Effect   = "Allow"
        Action   = ["s3:GetObject", "s3:PutObject"]
        Resource = "${var.bucket_arn}/*"
      }
    ]
  })
}



