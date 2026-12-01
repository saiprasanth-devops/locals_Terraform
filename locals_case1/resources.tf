resource "aws_instance" "web_server" {
  ami           = "ami-0055977a6e828a4f4"
  instance_type = local.instancetype

  tags = local.tagsName
}
data "aws_instance" "web" {

 
}

locals{


    tagsName={

        Name = "Tettaform-EC2"
    }
instancetype= "t2.micro"
instanceid = data.aws_instance.web.id

}

data "aws_instance" "web1" {

    instance_id = local.instanceid
 
}

output "getinstanceid" {

    value = data.aws_instance.web1.instance_id
  
}

locals{

   avaliableregion = data.aws_instance.web1.availability_zone
}

output "avaliableregion"{


    value =local.avaliableregion
}



