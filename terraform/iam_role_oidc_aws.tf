data "aws_iam_policy_document" "assume_role_policy_oidc_aws" {
  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]
    effect  = "Allow"

    condition {
      test     = "StringEquals"
      variable = "${local.oidc_provider_hostname}:aud"
      values   = ["sts.amazonaws.com"]
    }

    condition {
      test     = "StringLike"
      variable = "${local.oidc_provider_hostname}:sub"
      values = [
        "repo:ulfiac/aws-bootstrap:environment:aws_mgmt",
        "repo:ulfiac/infra:environment:aws_mgmt"
      ]
    }

    principals {
      identifiers = [aws_iam_openid_connect_provider.oidc_gha.arn]
      type        = "Federated"
    }
  }
}

resource "aws_iam_role" "oidc_aws" {
  assume_role_policy = data.aws_iam_policy_document.assume_role_policy_oidc_aws.json
  name               = local.name_iam_role_oidc_aws
}

resource "aws_iam_role_policy_attachments_exclusive" "oidc_aws" {
  role_name = aws_iam_role.oidc_aws.name
  policy_arns = [
    data.aws_iam_policy.admin_access.arn,
    data.aws_iam_policy.billing.arn
  ]
}
