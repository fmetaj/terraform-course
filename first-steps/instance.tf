provider "aws" {
  
  region = "us-east-1"
}
data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["137112412989"] # Amazon

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}
resource "aws_instance" "web" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type["example"]

  subnet_id = module.vpc.public_subnets[0]
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  key_name = aws_key_pair.mykey.key_name
  user_data = templatefile("${path.module}/templates/web.tpl", {
    "region" = var.aws_region
  })




  tags = {
    Name = "example"
  }
}

resource "aws_security_group" "allow_ssh" {
  name        = "allow_ssh"
  description = "Allow ssh inbound traffic and all outbound traffic"
  vpc_id      = module.vpc.vpc_id

  ingress {
    from_port        = 22                            
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = ["81.26.206.4/32"]
    ipv6_cidr_blocks = ["::/0"]
  }
egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "allow_ssh"
  }
}
resource "aws_key_pair" "mykey" {
  key_name   = "demo-mykey"
  public_key = file("${path.module}/mykey.pub")
  
}
