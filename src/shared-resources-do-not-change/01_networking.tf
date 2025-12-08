resource "aws_default_vpc" "shared_vpc" {
}

resource "aws_internet_gateway" "internet_gateway_default" {
  vpc_id = aws_default_vpc.shared_vpc.id
}

resource "aws_default_route_table" "example" {
  default_route_table_id = aws_default_vpc.shared_vpc.default_route_table_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.internet_gateway_default.id
  }
}

resource "aws_default_security_group" "default" {
  vpc_id = aws_default_vpc.shared_vpc.id

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}