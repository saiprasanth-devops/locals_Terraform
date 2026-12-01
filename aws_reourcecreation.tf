resource "aws_instance" "example" {
  ami           = local.ami
  instance_type = local.instance_type

  tags = local.tags
}


