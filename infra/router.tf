resource "aws_route_table" "public_route" {
  vpc_id = aws_vpc.main.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.id
    }

    tags = {
      Name = "${var.project}-public_route"
    }
}

resource "aws_route_table_association" "public_route_assoc" {
  for_each = var.public_subnets
  subnet_id = each.value
  route_table_id = aws_route_table.public_route.id
}

resource "aws_eip" "nat_eip" {
  domain = "vpc"
  depends_on = [ aws_internet_gateway.igw ]
  tags = {
    Name = "${var.project}-nat_eip"
  }
}

resource "aws_nat_gateway" "nat_gw" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id = aws_subnet.public_subnet["a"].id
  tags = {
    Name = "${var.project}-nat_gw"
  }
}

resource "aws_route_table" "private_route" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gw.id
  }

  tags = {
    Name = "${var.project}-private_route"
  }
}

resource "aws_route_table_association" "private_route_assoc" {
  for_each = var.private_subnets
  subnet_id = each.value
  route_table_id = aws_route_table.private_route.id
}