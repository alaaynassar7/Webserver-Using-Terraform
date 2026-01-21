terraform {
  backend "s3" {
    bucket = "alaa-terraform-bucket" 
    key    = "day3/terraform.tfstate"
    region = "us-west-1"
  }
  }