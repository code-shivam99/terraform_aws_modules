data "aws_ami" "amazone_linux_2026" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}


#public ec2 instance
resource "aws_instance" "public_instance" {
  ami           = data.aws_ami.amazone_linux_2026.id
  instance_type = var.instance_type
  #   key_name      = var.key_name

  tags = {
    Name = "Public EC2 Instance"
    env  = "Prod"
  }
}