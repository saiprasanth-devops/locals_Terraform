locals{

    ingress =  {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
  
  }

  egress =  {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
   
  }

  instance_type= "t2.micro"



}