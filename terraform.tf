terraform {
  backend "s3" {
    bucket       = "karthik-terraform-state-6506practice"
    key          = "terraform-aws-project/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}