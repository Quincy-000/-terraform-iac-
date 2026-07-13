terraform {

  required_providers {

    aws = {

      source = "hashicorp/aws"

      version = "~> 5.0"

    }

  }

  required_version = ">= 1.5.0"

}

provider "aws" {

  region = "us-east-1"

}

resource "aws_instance" "web_server" {

  ami = "ami-0521cb2d60cfbb1a6" # Amazon Linux 2 (us-east-1)

  instance_type = "t3.micro"

  tags = {

    Name = var.instance_name

  }

}

 resource "aws_s3_bucket" "state_bucket" {
  bucket = "my-terraform-state-quincy-12345"
}

resource "aws_dynamodb_table" "state_lock" {
  name         = "terraform-lock-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}