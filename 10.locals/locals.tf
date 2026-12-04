locals {
  name = "${var.project}-${var.environment}"
  instance_type = "t3.micro"
  ami_id = data.aws_ami.joindevops.id
}

