terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.37.0"
    }
  } 
}
provider "aws" {
    region = "us-east-1"
  
}
resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr
    instance_tenancy = var.instance_tenancy
    tags = {
      Name = var.vpc_name
    }
   
}

resource "aws_subnet" "Public_subnet" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "Public_subnet"
  }
}
resource "aws_subnet" "private_subnet" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.2.0/24"

  tags = {
    Name = "Private_subnet"
  }
}