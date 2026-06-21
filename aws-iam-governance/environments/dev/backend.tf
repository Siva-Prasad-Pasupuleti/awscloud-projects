terraform {
  backend "s3" {
    bucket       = "myterraform-02"
    key          = "terraform_state/projects/IAM/dev/terraform.tfstate"
    region       = "eu-west-1"
    use_lockfile = true
    encrypt      = true
  }
}
