#key pair (login)

resource aws_key_pair my_key {
  key_name   = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub")
}
#VPC & Security Group
resource aws_vpc my_vpc {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = "uzair-custom-vpc"
  }
}

# Create an Internet Gateway for the VPC
resource aws_internet_gateway my_igw {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "my-igw"
  }
}

# Create a Public Subnet
resource aws_subnet public_subnet {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "us-east-1a"
  tags = {
    Name = "my-public-subnet"
  }
}

# Create a Route Table for Public Subnet
resource aws_route_table public_rt {
  vpc_id = aws_vpc.my_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my_igw.id
  }

  tags = {
    Name = "my-public-rt"
  }
}

# Associate the Route Table with the Public Subnet
resource aws_route_table_association public_assoc {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

resource aws_security_group my_security_group{
    name = "${var.env}-automate-sg"
    description = "This will add a TF generated security group"
    vpc_id = aws_vpc.my_vpc.id

    #inbound rules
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
        Name = "${var.env}-automate-sg"
    }
}
#ec2 instance
resource "aws_instance" "my_instance" {
  for_each = tomap({
    ec2-automated-micro = "t2.micro",
    ec2-automated-medium = "t2.medium"
  })

  depends_on = [ aws_security_group.my_security_group, aws_key_pair.my_key ]
  key_name = aws_key_pair.my_key.key_name
  subnet_id = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.my_security_group.id]
  instance_type = each.value
  ami = var.ec2_ami_id #ubuntu
  user_data = file("install-nginx.sh")
  
  root_block_device {
    volume_size = var.env == "prod" ? 20 : var.ec2_default_root_storage_size
    volume_type = "gp3"
  }

  tags = {
    Name = each.key
  }
}