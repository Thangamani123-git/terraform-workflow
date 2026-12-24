
module "networking" {
  source               = "./modules/networking"
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  subnet_cidr          = var.subnet_cidr
  public_subnet_2_cidr = var.public_subnet_2_cidr
}
module "compute" {
  source        = "./modules/compute"
  environment   = var.environment
  instance_type = var.instance_type
  ami_id        = var.ami_id
  subnet_id     = module.networking.subnet_id
  sg_id         = module.networking.sg_id
  bucket_arn    = aws_s3_bucket.terra-s3-bucket.arn
  depends_on    = [module.networking]
}
resource "aws_s3_bucket" "terra-s3-bucket" {
  bucket_prefix = "${var.environment}-terra-s3-bucket-"
}
resource "aws_s3_bucket_versioning" "terra-s3-versioning" {
  bucket = aws_s3_bucket.terra-s3-bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "terra-s3-encryption" {
  bucket = aws_s3_bucket.terra-s3-bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "terra-s3-public-block" {
  bucket = aws_s3_bucket.terra-s3-bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
