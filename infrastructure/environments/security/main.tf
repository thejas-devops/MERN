terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "mern-terraform-state-968267516716-ap-south-1"
    key    = "mern/shared-network/terraform.tfstate"
    region = "ap-south-1"
  }
}

module "security" {
  source = "../../modules/security"

  project_name = "mern"
  vpc_id       = data.terraform_remote_state.network.outputs.application_vpc_id
}