locals {
  # OIDC provider hostname is a stable constant defined by GitHub and AWS specifications; hardcoded for security and stability reasons
  oidc_provider_hostname = "token.actions.githubusercontent.com"

  name_iam_policy_oidc_github  = "oidc-github"
  name_iam_policy_oidc_grafana = "oidc-grafana"

  name_iam_role_oidc_aws     = "oidc-aws"
  name_iam_role_oidc_github  = "oidc-github"
  name_iam_role_oidc_grafana = "oidc-grafana"
}
