locals {
  org     = "tf-core"
  project = "gallery"

  namespace = "${local.org}-${local.project}"

  infra = {
    asg = {
      deploy_version = "1.0.0"
    }

    db = {
      password = var.infra_db_password
    }
  }
}
