locals {
  namespace = var.namespace

  vpc_id = var.vpc_id

  asg = {
    name = "app"

    min_size         = 2
    max_size         = 4
    desired_capacity = 2

    vpc_zone_identifier = var.asg_vpc_zone_identifier
    target_group_arns   = var.asg_target_group_arns

    health_check_type         = "ELB"
    health_check_grace_period = 600

    instance_refresh = {
      strategy = "Rolling"
      
      preferences = {
        min_healthy_percentage = 100
        max_healthy_percentage = 200
        instance_warmup        = 60
      }
    }

    deploy_version = var.asg_deploy_version

  }

  lt = {
    name = "app"

    image_id      = data.aws_ami.amazon_linux.id
    instance_type = "t3.small"

    iam_instance_profile = {
      name = var.lt_iam_instance_profile_name
    }

    user_data = base64encode(templatefile("${path.module}/templates/user_data.sh.tpl", {
      profile     = "dev"
      server_port = 8080
    }))

    allow_access = {
      port               = 8080
      security_group_ids = var.lt_allow_access_security_group_ids
    }
  }
}