terraform {
  backend "s3" {
    bucket         = "sanjeeva-eks-prod-tf-state"
    key            = "dev/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "eks-prod-terraform-lock"
    encrypt        = true
  }
}