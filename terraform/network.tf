resource "aws_vpc" "kamila_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true

  tags = {
    Name = "kamila"
  }
}

resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.kamila_vpc.id
  cidr_block              = var.public_subnet_cidr
  map_public_ip_on_launch = true
  availability_zone       = var.availability_zone

  tags = {
    Name = "kamila-public"
  }
}

resource "aws_subnet" "public_b" {
  vpc_id                  = aws_vpc.kamila_vpc.id
  cidr_block              = var.public_subnetb_cidr
  map_public_ip_on_launch = true
  availability_zone       = var.availability_zoneb
}

resource "aws_db_subnet_group" "db_public" {
  subnet_ids = [ aws_subnet.public_subnet.id, aws_subnet.public_b.id ]
}

resource "aws_internet_gateway" "internet_gateway" {
  vpc_id = aws_vpc.kamila_vpc.id

  tags = {
    Name = "kamila-igw"
  }

}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.kamila_vpc.id

  tags = {
    Name = "kamila-public-rt"
  }
}

resource "aws_route" "default_route" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.internet_gateway.id
}

resource "aws_route_table_association" "mtc_public_rt_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}
