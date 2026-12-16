terraform {
  required_version = "~> 1.17.0"

  cloud {
    organization = "devsecops-lab-secure-aws-infrastructure"

    workspaces {
      name = "devsecops-lab-aws"
    }
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

