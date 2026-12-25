resource "aws_instance" "roboshop-example" {
  ami           = "ami-0055977a6e828a4f4"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.roboshopexample.id]

  tags = {
    Name = "roboshop-example"
  }
}

resource "aws_security_group" "roboshop-example" {
  name        = "roboshop-example"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    prefix_list_ids = [aws_vpc_endpoint.my_endpoint.prefix_list_id]
  }

  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    prefix_list_ids = [aws_vpc_endpoint.my_endpoint.prefix_list_id]
  }
  
  tags = {
    Name = "roboshop-example"
  }
}