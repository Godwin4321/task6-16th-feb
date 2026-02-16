variable "region" {
  default = "us-east-1"
}

variable "instance_type" {
  default = "t2.micro"
}

variable "key_name" {
  description = "Existing AWS keypair name"
}

variable "ecr_image_url" {
  description = "ECR image URL without tag"
}
