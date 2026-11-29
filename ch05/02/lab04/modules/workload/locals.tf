locals {
  namespace = var.namespace

  vpc_id = var.vpc_id

  instance = {
    name = "web"

    ami                         = data.aws_ami.amazon_linux.id
    instance_type               = "t3.small"
    associate_public_ip_address = false
    subnet_id                   = var.instance_subnet_id

    allow_access = {
      port               = 80
      security_group_ids = var.instance_allow_access_security_group_ids
    }

    iam_instance_profile = var.instance_iam_instance_profile
  }

  lb = {
    target_group_arn = var.lb_target_group_arn
  }
}