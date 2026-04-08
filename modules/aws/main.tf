# StatusPage AWS Infrastructure Module
# This module provisions the infrastructure needed to run StatusPage on AWS.

terraform {
  required_version = ">= 1.5.0"
}

resource "aws_vpc" "statuspage" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "statuspage-vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.statuspage.id
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, 1)
  map_public_ip_on_launch = true

  tags = {
    Name = "statuspage-public"
  }
}

resource "aws_instance" "statuspage" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.public.id

  root_block_device {
    volume_size = 50
    volume_type = "gp3"
  }

  tags = {
    Name = "statuspage"
  }
}

resource "aws_db_instance" "postgresql" {
  identifier           = "statuspage-db"
  engine               = "postgres"
  engine_version       = "16"
  instance_class       = var.db_instance_class
  allocated_storage    = var.db_allocated_storage
  db_name              = "statuspage"
  username             = "statuspage"
  skip_final_snapshot  = true

  tags = {
    Name = "statuspage-db"
  }
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}
