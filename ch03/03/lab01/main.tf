resource "aws_security_group" "web" {
  name = "${local.namespace}-sg-instance-web"

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.namespace}-sg-instance-web"
  }

  # lifecycle {
  #   create_before_destroy = true
  #   prevent_destroy = true
  # }
}

resource "aws_security_group" "was" {
  name = "${local.namespace}-sg-instance-was"

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.namespace}-sg-instance-was"
  }

  # lifecycle {
  #   ignore_changes = [tags]
  #   replace_triggered_by = [aws_security_group.web]
  # }
}