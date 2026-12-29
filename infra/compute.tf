resource "aws_instance" "app" {
  ami                   = "ami-0c55b159cbfafe1f0"
  instance_type         = "t3.micro"
  subnet_id             = aws_subnet.private_subnet.id
  vpc_security_group_ids = [ aws_security_group.app_sg.id ]
  iam_instance_profile  = aws_iam_instance_profile.ec2_role.name 
  user_data = file("scripts/user_data_app.sh")

  tags = {
    Name = "${var.project}-app_ec2"
    Role = "private"
  }
}

resource "aws_instance" "monitoring" {
  ami = "aws_iam_instance_profile"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.private_subnet.id
  vpc_security_group_ids = [ aws_security_group.da_sg.id ]
  iam_instance_profile = aws_iam_instance_profile.ec2_role.name 

  tags = {
    Name = "${var.project}-monitoring_ec2"
    Role = "monitoring"
  }
}