output "sg" {
  value = {
    (aws_security_group.instance_01.name) = {
      id = aws_security_group.instance_01.id
    }

    (aws_security_group.instance_02.name) = {
      id = aws_security_group.instance_02.id
    }
  }
}
