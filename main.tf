
module "networking" {
  source      = "./modules/networking"
  environment = var.environment
  vpc_cidr    = var.vpc_cidr
  subnet_cidr = var.subnet_cidr
  public_subnet_2_cidr = var.public_subnet_2_cidr
}
module "compute" {
  source        = "./modules/compute"
  environment   = var.environment
  instance_type = var.instance_type
  ami_id        = var.ami_id
  subnet_id     = module.networking.subnet_id
  sg_id         = module.networking.sg_id
  depends_on    = [module.networking]
}
resource "aws_s3_bucket" "terra-s3-bucket" {
  bucket_prefix = "${var.environment}-terra-s3-bucket-"
}

