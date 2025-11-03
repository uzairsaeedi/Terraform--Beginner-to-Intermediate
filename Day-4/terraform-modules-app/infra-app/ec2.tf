#key pair (login)

resource aws_key_pair my_key {
  key_name   = "${var.env}-infra-app-key-ec2"
  public_key = file("terra-key-ec2.pub")
  tags = {
    Environment = var.env
  }
}
#VPC & Security Group
resource aws_default_vpc default {
  
}


resource aws_security_group my_security_group{
    name = "${var.env}-infra-app-sg"
    description = "This will add a TF generated security group"
    vpc_id = aws_vpc.my_vpc.id

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "SSH open"
    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "HTTP open"
    }

    ingress {
        from_port = 8000
        to_port = 8000
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "Flask app"
    }

    ingress {
        from_port = 443
        to_port = 443
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "HTTPS open"
    }
    #outbound rules
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        description = "all access open outbound"
    }

    tags = {
        Name = "${var.env}-infra-app-sg"
    }
}
#ec2 instance
resource "aws_instance" "my_instance" {
  count = var.instance_count

  depends_on = [ aws_security_group.my_security_group, aws_key_pair.my_key ]
  key_name = aws_key_pair.my_key.key_name
  subnet_id = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.my_security_group.id]
  instance_type = var.instance_type
  ami = var.ec2_ami_id #ubuntu
  
  root_block_device {
    volume_size = var.env == "prod" ? 20 : 10
    volume_type = "gp3"
  }

  tags = {
    Name = "${var.env}-infra-app-ec2"
    Environment = var.env
  }
}