resource "aws_instance" ec2 {
  for_each = var.instance_config

  ami = tostring(each.value.ami)
  instance_type = tostring(each.value.instance_type)

  tags = {
    Name = "Victor Instance ${tostring(each.key)}"
  }
}