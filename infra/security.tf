resource "aws_security_group" "alb_sg" {
  name = "${var.project}-alb-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = [ "0.0.0.0/0" ]
  }
}

resource "aws_security_group" "da_sg" {
  name = "${var.project}-da-sg"
  description = "sg untuk prometheus dan grafana"
  vpc_id = aws_vpc.main.id

  ingress {
    description = "grafana"
    from_port = 3000
    to_port = 3000
    protocol = "tcp"
    cidr_blocks = [ "10.20.0.0/16" ]
  }

  ingress {
    description = "prometheus"
    from_port = 9090
    to_port = 9090
    protocol = "tcp"
    cidr_blocks = [ "10.20.0.0/16" ]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = [ "0.0.0.0/0" ]
  }
}

resource "aws_security_group" "app_sg" {
  name = "${var.project}-app-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
  }

  ingress {
    from_port = 9090
    to_port = 9090
    protocol = "tcp"
    cidr_blocks = [ "10.20.0.0/16" ]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = [ "0.0.0.0/0" ]
  }
}