module "vpc" {
  source = "./modules/vpc"

  namespace = local.namespace

  name                 = "main"
  cidr_block           = "192.168.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
}

module "subnet" {
  source = "./modules/subnet"

  namespace = local.namespace

  name              = "public-a"
  cidr_block        = "192.168.56.0/24"
  availability_zone = "ap-northeast-2a"

  vpc_id = module.vpc.id
}
