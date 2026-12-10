terraform {
  backend "s3" {
    bucket  = "vprobuc-100"
    key     = "vprofile-eks/terraform.tfstate"
    region  = "ap-southeast-2"
    encrypt = true
  }
}