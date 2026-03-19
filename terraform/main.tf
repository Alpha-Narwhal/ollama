terraform {
  required_version = ">= 1.6"

  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}

# Define an EC2 instance resource
resource "aws_instance" "app_server" {
  ami           = "ami-0c55b159cbfafe1f0" # Example AMI ID for us-west-2, find a current AMI for your region
  instance_type = "t2.micro"

  tags = {
    Name = "TerraformEC2Instance"
  }
}
