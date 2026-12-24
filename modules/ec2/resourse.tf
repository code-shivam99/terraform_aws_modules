data "aws_ami" "amazone_linux_2026" {
  most_recent = true


  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  owners = ["139720612996"] # Amazon's AWS account ID for official AMIs
}

#public ec2 instance
resource "aws_instance" "public_instance" {
  ami           = data.aws_ami.amazone_linux_2026.id
  instance_type = var.instance_type
  #   key_name      = var.key_name

  tags = {
    Name = "Public EC2 Instance"
    env  = "Production"
  }
}