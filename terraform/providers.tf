terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.10.0"
  }
}
}
provider "aws" {
  region              = "us-east-1"
  shared_config_files = ["%USERPROFILE%/.aws/credentials"]  
}