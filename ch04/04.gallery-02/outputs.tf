output "instance" {
  value = {
    (local.instance.name) = {
      id        = aws_instance.app.id
      public_ip = aws_instance.app.public_ip
    }
  }
}

output "web_endpoint" {
  value = "http://${aws_instance.app.public_ip}:${local.instance.allow_access.port}"
}
