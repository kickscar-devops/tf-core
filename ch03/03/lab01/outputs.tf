output "sg" {
  value = {
    (aws_security_group.web.name) = {
      id = aws_security_group.web.id
    }

    (aws_security_group.was.name) = {
      id = aws_security_group.was.id
    }
  }
}
