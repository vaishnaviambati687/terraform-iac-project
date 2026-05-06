terraform {
  backend "s3" {
    bucket         = "vaishnavi-terraform-state"
    key            = "project3/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock"
  }
}