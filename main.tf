provider "aws" {
  region = "us-east-2"
  profile = "terraform-ci"
}

#Apparently you can't set the value directly. You can name it in a terraform.tfvars file
variable "vpc_cidr_block" {
  description = "The CIDR block for the VPCß"
}

variable "dev_subnet_1_cidr_block" {
  description = "The CIDR block for the first development subnet"
}

resource "aws_vpc" "development-vpc" {
  cidr_block = var.vpc_cidr_block
  tags = {
    Name = "development"
  }
}

resource "aws_subnet" "dev-subnet-1" {
  vpc_id = aws_vpc.development-vpc.id
  cidr_block = var.dev_subnet_1_cidr_block
  availability_zone = "us-east-2a"
  tags = {
    Name = "dev-subnet-1"
  }
}

resource "aws_subnet" "dev-subnet-2" {
  vpc_id = aws_vpc.development-vpc.id
  cidr_block = "10.0.20.0/24"
  availability_zone = "us-east-2b"
  tags = {
    Name = "dev-subnet-2"
  }
}

# data: used to query existing resources in AWS
# This example queries the default VPC in the specified AWS region
data "aws_vpc" "default" {
  default = true
}

#calling a resource from a query
resource "aws_ec2_tag" "default_vpc_name" {
  resource_id = data.aws_vpc.default.id
  key   = "Name"
  value = "default"
}

# Show outputs after running an apply
output "dev-vpc-id" {
  value = aws_vpc.development-vpc.id
}

#You can only show one output value. You can't add multiple vaules to an output block
output "dev-subnet-1-id" {
  value = aws_subnet.dev-subnet-1.id
}