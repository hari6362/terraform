resource "aws_instance" "provision-instance" {
  ami                    = "ami-0055977a6e828a4f4"
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_terraform.id] # list

  tags = {
    Name        = "terraform Demo-1"
    project     = "roboshop"
    Environment = "Dev"
  }

  # provisioner "local-exec" {
  #   when    = create
  #   command = "echo ${self.private_ip} > inventory.ini"
  # }

  # provisioner "local-exec" {
  #   command = "echo instance created"
  # }

  # provisioner "local-exec" {
  #   when    = destroy
  #   command = "echo instance is going to be destroyed"
  # }

  # provisioner "local-exec" {
  #   when    = destroy
  #   command = "echo > inventory.ini"
  # }

  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "thepassword"
    host     = self.public_ip
  }

  provisioner "remote-exec" {
    inline = [
      "sudo dnf install nginx -y",
      "sudo systemctl enable nginx",
      "sudo systemctl start nginx",
      "sudo systemctl status nginx"
    ]

  }
}



# It creates in default VPC
resource "aws_security_group" "allow_terraform" {
  name        = "allow_terraform"
  description = "Allow TLS inbound traffic and all outbound traffic"

  # outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # all traffic
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp" # all traffic
    cidr_blocks = ["0.0.0.0/0"]
  }


  # Allow HTTP
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow_terraform"
  }
}

