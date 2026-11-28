locals {
  org       = "tf-core"
  project   = "rds-ex"
  namespace = "${local.org}-${local.project}"

  vpc_id = data.aws_vpc.default.id

  db = {
    name = "app"

    engine            = var.db_engine
    engine_version    = var.db_engine_version
    instance_class    = var.db_instance_class
    allocated_storage = 20
    storage_type      = "gp3"

    db_name  = var.db_name
    username = var.db_username
    password = var.db_password
    port     = 3306

    subnet_ids          = data.aws_subnets.default.ids
    publicly_accessible = false

    allow_access = {
      cidr_blocks = [data.aws_vpc.default.cidr_block]
    }
  }
}
