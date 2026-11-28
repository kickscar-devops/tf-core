resource "aws_security_group" "web" {
  name        = "${local.namespace}-sg-web"
  description = "${local.namespace} default_tags test"

  tags = {
    Name = "${local.namespace}-sg-web"
  }
}

# aws ec2 describe-security-groups
# aws ec2 describe-security-groups --group-ids <sg-id>
