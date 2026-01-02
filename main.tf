resource "aws_vpc" "myownvpc" {
  cidr_block = var.Network_app.vpccidr
  tags = {
    Name = var.Network_app.vpcname
  }
}
resource "aws_subnet" "private_subnet" {
  vpc_id = aws_vpc.myownvpc.id
  cidr_block = var.Network_app.pr_sub_info.prsubnetcidr
  availability_zone = var.Network_app.pr_sub_info.prsubnetaz
  tags = {
    Name = var. Network_app.pr_sub_info.prsubnetname
  }
}
resource "aws_subnet" "public_subnet" {
  vpc_id = aws_vpc.myownvpc.id
  cidr_block = var.Network_app.pub_sub_info.pubsubcidr
  availability_zone = var.Network_app.pub_sub_info.pubsubaz
  tags = {
    Name = var.Network_app.pub_sub_info.pubsubname
  }
}
resource "aws_route_table" "myprroute" {
  vpc_id = aws_vpc.myownvpc.id
  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.myprnat.id
  }
    tags = {
        Name = "private-rt"
    }

  }

resource "aws_nat_gateway" "myprnat" {
  connectivity_type = "private"
  subnet_id = aws_subnet.private_subnet.id
}
resource "aws_route_table" "mypubroute" {
    vpc_id = aws_vpc.myownvpc.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.mypubigw.id
    }
    tags = {
      Name = "public-rt"
    }
  
}
resource "aws_internet_gateway" "mypubigw" {
  vpc_id = aws_vpc.myownvpc.id
   
}
resource "aws_route_table_association" "myprsub" {
  route_table_id = aws_route_table.myprroute.id
  subnet_id =  aws_subnet.private_subnet.id
}
resource "aws_route_table_association" "mypubsub" {
  route_table_id = aws_route_table.mypubroute.id
  subnet_id = aws_subnet.public_subnet.id
}
resource "aws_security_group" "mysg" {
    name = var.Network_app.sg_info.sgname
    description = var.Network_app.sg_info.sgdescription
    vpc_id = aws_vpc.myownvpc.id

}
resource "aws_vpc_security_group_ingress_rule" "ssh" {
    security_group_id =  aws_security_group.mysg.id
    from_port = 22
    ip_protocol = "tcp"
    to_port = 22
    cidr_ipv4 = "0.0.0.0/0"
 }

resource "aws_key_pair" "myownkey" {
  public_key = file("~/.ssh/id_ed25519.pub")
  key_name = "novkey"
}
data "aws_ami" "apsouth1" {
  filter {
    name = "name"
    values = ["ubuntu-pro-server/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-pro-server-20250919"]
  }
  owners = [ "099720109477" ]
} 

resource "aws_instance" "myec2" {
  ami = data.aws_ami.apsouth1.id
  instance_type = "t3.micro"
  key_name = aws_key_pair.myownkey.key_name
  associate_public_ip_address = true
  subnet_id = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.mysg.id]
  tags = {
    Name = "myterraformec2"
  } 
}

