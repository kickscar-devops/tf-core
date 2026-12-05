locals {
  org       = "tf-core"
  project   = "oidc-github"
  namespace = "${local.org}-${local.project}"

  github_repo = "kickscar-devops/*"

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