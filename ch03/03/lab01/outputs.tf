output "sg" {
  value = {
    (aws_security_group.this.name) = {
      id = aws_security_group.this.id
    }

    (aws_security_group.that.name) = {
      id = aws_security_group.that.id
    }
  }
}
