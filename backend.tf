terraform {
  backend "s3" {
    bucket       = "terraform-s3-d076"
    key          = "dev/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}