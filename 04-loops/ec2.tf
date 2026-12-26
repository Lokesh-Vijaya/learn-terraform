resource "aws_instance" "roboshop" {
  count = length(var.instances)
  ami           = var.ami_id
  instance_type = var.environment == "dev" ? "t3.micro":"t3.medium"
  vpc_security_group_ids = [
    aws_security_group.common.id,
    aws_security_group.roboshop[count.index].id
  ]

  tags = {
    Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
  }
}

resource "aws_security_group" "common" {
  name        = "${var.project}-common"
  description = "Allow TLS inbound traffic and all outbound traffic"



  egress {
    from_port       = var.from_port
    to_port         = 0
    protocol        = "-1"
    cidr_blocks = var.cidr
  }
  
  tags = {
    Name = "${var.project}-${var.environment}"
  }
}

resource "aws_security_group" "roboshop" {
  count = length(var.instances)
  name        = "${var.project}-${var.environment}-${var.instances[count.index]}"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port       = var.from_port
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  egress {
    from_port       = var.from_port
    to_port         = 0
    protocol        = "-1"
    cidr_blocks = var.cidr
  }
  
  tags = {
    Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
  }
}