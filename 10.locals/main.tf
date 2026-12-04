resource "aws_instance" "demo-instance" {
  ami           =  local.ami_id
  instance_type =  local.instance_type
  vpc_security_group_ids = [aws_security_group.allow_terraform.id] # list

  tags = {
    Name = local.name
  }
}



# It creates in default VPC
resource "aws_security_group" "allow_terraform" {
  name = "${local.name}-common"
  description = "Allow TLS inbound traffic and all outbound traffic"

# outbound traffic
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1" # all traffic
    cidr_blocks      = ["0.0.0.0/0"]
 }

}