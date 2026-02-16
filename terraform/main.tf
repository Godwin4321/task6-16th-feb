provider "aws" {
  region = var.region
}

module "ec2" {
  source = "./modules/ec2"

  instance_type = var.instance_type
  key_name      = var.key_name
  ecr_image_url = var.ecr_image_url
}
