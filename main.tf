resource "aws_vpc" "main_yogesh_vpc" {
    tags = {
        Name = var.vpc_name
    }
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "secure" {
  vpc_id     = aws_vpc.main_yogesh_vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "secure_subnet_1"
  }
}

resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.main_yogesh_vpc.id
  cidr_block = "10.0.2.0/24"

  tags = {
    Name = "private_subnet_1"
  }
}
resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.main_yogesh_vpc.id
  cidr_block = "10.0.3.0/24"

  tags = {
    Name = "public_subnet_2"
  }
}