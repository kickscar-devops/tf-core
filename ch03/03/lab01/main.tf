resource "aws_security_group" "instance_01" {
  name = "${local.namespace}-sg-instance-01-v2"

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.namespace}-sg-instance-01"
  }

  lifecycle {
    create_before_destroy = true
    # prevent_destroy = true
  }
}

resource "aws_security_group" "instance_02" {
  name = "${local.namespace}-sg-instance-02"

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.namespace}-sg-instance-02"
  }

  lifecycle {
    ignore_changes = [tags]
    replace_triggered_by = [aws_security_group.instance_01]
  }
}