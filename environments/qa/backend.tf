terraform {
  backend "s3" {
    bucket       = "nikhil-vpc-terraform-state-2026-unique"
    key          = "qa/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
