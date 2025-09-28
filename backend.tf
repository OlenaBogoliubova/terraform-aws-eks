terraform {
  backend "s3" {
    bucket = "obogol-eks-terraform-hw-5"
    key    = "eks/terraform.tfstate"
    region = "eu-central-1"
  }
}
