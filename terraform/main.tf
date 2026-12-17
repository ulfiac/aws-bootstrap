locals {
  # OIDC provider hostname is a stable constant defined by GitHub and AWS specifications; hardcoded for security and stability reasons
  oidc_provider_hostname = "token.actions.githubusercontent.com"

  name_iam_policy_oidc_github  = "role-switch-oidc-github"
  name_iam_policy_oidc_grafana = "role-switch-oidc-grafana"

  name_iam_role_oidc_aws     = "role-switch-oidc-aws"
  name_iam_role_oidc_github  = "role-switch-oidc-github"
  name_iam_role_oidc_grafana = "role-switch-oidc-grafana"
}
