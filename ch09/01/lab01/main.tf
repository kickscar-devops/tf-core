resource "aws_security_group" "this" {
  name = "${local.namespace}-sg"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "this" {
  instance_type = "t3.large"
}
