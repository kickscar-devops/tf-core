locals {
  org     = "tf-core"
  project = "gallery"

  namespace = "${local.org}-${local.project}"

  infra = {
    asg = {
      deploy_version = "1.2.0"
    }
  }
}
