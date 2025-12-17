terraform {
  backend "s3" {
    bucket = "terraform-tfstate-hamdi"
    key    = "lab1/terraform.tfstate"
    region = "us-east-1"
    dynamodb_table = "dynamodb-terra"
  }
}
