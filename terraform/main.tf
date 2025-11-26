####################################################
# DATA SOURCES
####################################################
data "aws_ami" "ubuntu22_04" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

data "aws_vpc" "default" {
  default = true
}

####################################################
# SECURITY GROUP
####################################################
resource "aws_security_group" "ssh_sg" {
  name        = "ssh-access"
  description = "Allow SSH inbound traffic"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

####################################################
# EC2 INSTANCES (Blue/Green)
####################################################
resource "aws_instance" "blue_web" {
  ami                    = data.aws_ami.ubuntu22_04.id
  instance_type          = "t3.micro"
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.ssh_sg.id]
  tags = {
    Name        = "blue-web"
    Environment = "blue"
  }
}

resource "aws_instance" "green_web" {
  ami                    = data.aws_ami.ubuntu22_04.id
  instance_type          = "t3.micro"
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.ssh_sg.id]
  tags = {
    Name        = "green-web"
    Environment = "green"
  }
}
