terraform {

  backend "s3" {

    bucket = "myterraform-02"

    key = "terraform_state/projects/compute/dev/terraform.tfstate"

    region = "eu-west-1"

    encrypt = true
  }
}
