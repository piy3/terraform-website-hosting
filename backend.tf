terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

# remote backend configuration (s3)
  backend "s3" {
    bucket         = "static-website-tf-backend-oo7"
    key            = "terraform.tfstate"
    region         = "eu-north-1"
    encrypt        = true
    use_lockfile     = true
  }
}

provider "aws" {
  region = "eu-north-1"
}