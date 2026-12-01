resource "aws_instance" "example" {
  ami           = "ami-0055977a6e828a4f4"
  instance_type = "t2.micro" == local.instance_type ? "t3.micro" : "t2.micro"
 vpc_security_group_ids = [aws_security_group.web_sg1.id,aws_security_group.web_sg2.id
 ]
  tags = {
    Name = "HelloWorld"
  }


}

# 1. Create the Security Group
resource "aws_security_group" "web_sg1" {
  name        = "web-server-sg1"
  description = "Allow SSH and HTTP inbound traffic"


  # Inbound Rule: HTTP
  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
  
  }

  # Outbound Rule: Allow all traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
   
  }
   tags = {
    Name = "Test1"
  }
}


# 1. Create the Security Group
resource "aws_security_group" "web_sg2" {
  name        = "web-server-sg2"
  description = "Allow SSH and HTTP inbound traffic"


  # Inbound Rule: HTTP
  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"

  }

  # Outbound Rule: Allow all traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
  
  }
   tags = {
    Name = "Test2"
  }
}


