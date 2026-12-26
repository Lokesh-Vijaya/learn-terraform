resource "aws_instance" "roboshop-example" {
  ami           = var.ami_id
  instance_type = var.environment == "dev" ? "t3.micro":"t3.medium"
  vpc_security_group_ids = [aws_security_group.roboshop-example.id]

  tags = {
    Name = "roboshop-example"
  }
}

resource "aws_security_group" "roboshop-example" {
  name        = "roboshop-example"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port       = var.from_port
    to_port         = 0
    protocol        = "-1"
    cidr_blocks = var.cidr
  }

  egress {
    from_port       = var.from_port
    to_port         = 0
    protocol        = "-1"
    cidr_blocks = var.cidr
  }
  
  tags = {
    Name = "roboshop-example"
  }
}