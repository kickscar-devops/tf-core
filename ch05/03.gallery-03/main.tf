module "workload" {
  source    = "./modules/workload"
  namespace = local.namespace

  vpc_id = module.network.vpc.id

  asg_vpc_zone_identifier = [module.network.subnet["private-a"].id, module.network.subnet["private-b"].id]
  asg_target_group_arns   = [module.platform.lb.target_group_arn]
  asg_deploy_version      = local.infra.asg.deploy_version

  lt_iam_instance_profile_name       = module.platform.iam_instance_profile
  lt_allow_access_security_group_ids = [module.platform.lb.security_group_id]
}

module "platform" {
  source    = "./modules/platform"
  namespace = local.namespace

  vpc_id     = module.network.vpc.id
  lb_subnets = [module.network.subnet["public-a"].id, module.network.subnet["public-b"].id]
}

module "network" {
  source    = "./modules/network"
  namespace = local.namespace
}

