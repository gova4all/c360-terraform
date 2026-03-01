resource "aws_vpc" "c360_vpc" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true
  tags = { Name = "c360-vpc" }
}

resource "aws_subnet" "private_subnet" {
  vpc_id            = aws_vpc.c360_vpc.id
  cidr_block        = var.private_subnet_cidr
  map_public_ip_on_launch = false
  tags = { Name = "c360-private-subnet" }
}

resource "aws_security_group" "ec2_sg" {
  name   = "c360-ec2-sg"
  vpc_id = aws_vpc.c360_vpc.id

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}