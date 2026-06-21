terraform {

  backend "s3" {

    bucket = "myterraform-02"

    key = "terraform_state/projects/golden-ami/dev/terraform.tfstate"

    region = "eu-west-1"
  }
}
