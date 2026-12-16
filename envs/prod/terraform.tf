terraform {
  required_version = "~> 1.9.0"

  cloud {
    organization = "devsecops-lab-secure-aws-infrastructure"

    workspaces {
      name = "devsecops-lab-secure-aws-infrastructure"
    }
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}