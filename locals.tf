
#1. Store common values
locals {
  instance_type = "t2.micro"
  ami = "ami-0055977a6e828a4f4"
  tags= {
    Name = "HelloWorld"
  }
}

#2. Combine multiple strings
locals{

    instancename = "web-${var.checllocals}-app"

    
}

#3. Use conditional expressions
locals {
  instance_type = var.checllocals == "dev" ? "t3.large" : "t3.micro"
}


#4. Use functions
locals{


    env= upper(var.checllocals) 
}

#5. Combine lists and maps
locals{


    data = ["check","check2"]
}

#6. Perform calculations
locals {
  total_instances = 2 + 3
}

#7. Can we use data sources inside locals?
data "aws_ami" "example" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

locals {
  ami_id   = data.aws_ami.example.id
  ami_name = data.aws_ami.example.name
}


#8.use the resources
resource "aws_instance" "web" {
  ami           = "ami-123456"
  instance_type = "t2.micro"
}

locals {
  instance_id   = aws_instance.web.id
  instance_type = aws_instance.web.instance_type
  instance_name = "my-${aws_instance.web.id}"
}

output "instance_details" {
  value = local.instance_id
}