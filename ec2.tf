# ec2 instance code 

resource "aws_instance" "server1" {
  ami                    = "ami-08982f1c5bf93d976"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.private1.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name               = aws_key_pair.key1.key_name
  user_data              = file("setup.sh")

  tags = {
    Name       = "webserver1"
    env        = "Dev"
    created_by = "lareine"
  }
}

resource "aws_instance" "server2" {
  ami                    = "ami-045269a1f5c90a6a0"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.private2.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name               = aws_key_pair.key1.key_name
  user_data              = file("setup.sh")

  tags = {
    Name       = "webserver2"
    env        = "Dev"
    created_by = "lareine"
  }
}
