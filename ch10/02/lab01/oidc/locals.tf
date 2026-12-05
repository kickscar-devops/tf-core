locals {
  org       = "tf-core"
  project   = "oidc-github"
  namespace = "${local.org}-${local.project}"

  github_owner    = "kickscar-devops"
  github_owner_id = "266478071"

  github_subs = [
    "repo:${local.github_owner}/*:*",                         # 이름 형식 (2026-07-15 이전 저장소)
    "repo:${local.github_owner}@${local.github_owner_id}/*:*" # 불변 형식 (이후 저장소)
  ]

  iamrole = {
    name       = "github-workflow"
    policy_arn = data.aws_iam_policy.admin_access.arn
  }

  iamoidcp = {
    name            = "github-workflow"
    url             = "https://token.actions.githubusercontent.com"
    client_id_list  = ["sts.amazonaws.com"]
    thumbprint_list = ["ffffffffffffffffffffffffffffffffffffffff"]
  }
}