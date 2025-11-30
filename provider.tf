terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "6.0.0"
    }
  }

  backend "s3" {
    bucket = "mybucket-for-terraform-statefile-dev"
    key = "roboshop-dev-runnner"
    region = "us-east-1"
    encrypt = true
    use_lockfile = true
    
  }
}

provider "aws" {
    #Configuration Options
    region = "us-east-1"  
}