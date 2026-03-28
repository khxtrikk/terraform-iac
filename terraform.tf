#terraform block
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.38.0"
    }
  }
}

#Provider block
provider "aws" {
  region = "ap-south-1"
}