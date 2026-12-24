resource "aws_vpc" "main" {
    cidr_block = var.cidr
    enable_dns_hostnames = true
    enable_dns_support   = true

    tags = {
        Name    = "${var.project}-vpc"
        Project = "${var.project}"
    }  
}

resource "aws_subnet" "public_subnet" {
  for_each = var.public_subnets

  vpc_id     = aws_vpc.main
  cidr_block = each.value
  availability_zone = "${var.region}${each.key}"
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project}-subnet_public-${each.key}"
    Tier = "public"
  }
}

resource "aws_subnet" "private_subnet" {
    for_each = var.private_subnets

    vpc_id     = aws_vpc.main
    cidr_block = each.value
    availability_zone = "${var.region}${each.key}"

    tags = {
        Name = "${var.project}-subnet_private-${each.key}"
        Tier = "private"
    }
}

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.main.id
    tags = "${var.project}-gateway"
}

