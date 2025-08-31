provider "aws" {
  region = "us-east-1"
  profile = "default"
}
provider "aws" {
  alias  = "ireland"
  region = "eu-west-1"
}
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}