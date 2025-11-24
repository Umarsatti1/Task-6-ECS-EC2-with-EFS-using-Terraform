terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.22.1"
    }
  }

  backend "s3" {
    bucket         = "umarsatti-terraform-state-file-s3-bucket"  
    key            = "Task-6/terraform.tfstate"
    region         = "us-east-1"  
    encrypt        = true
    use_lockfile   = true
  }
}

provider "aws" {
    region = "us-east-1"
}