data "aws_iam_policy_document" "assume_role_policy_oidc_grafana" {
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
        "repo:ulfiac/infra:environment:grafana"
      ]
    }

    principals {
      identifiers = [aws_iam_openid_connect_provider.oidc_gha.arn]
      type        = "Federated"
    }
  }
}

resource "aws_iam_role" "oidc_grafana" {
  assume_role_policy = data.aws_iam_policy_document.assume_role_policy_oidc_grafana.json
  name               = local.name_iam_role_oidc_grafana
}

data "aws_iam_policy_document" "oidc_grafana" {
  statement {
    sid    = "TerraformStateS3"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject",
    ]
    resources = ["${module.tf_state_bucket_us_east_2.terraform_state_bucket_arn}/grafana/*"]
  }

  statement {
    sid       = "TerraformStateS3List"
    effect    = "Allow"
    actions   = ["s3:ListBucket"]
    resources = [module.tf_state_bucket_us_east_2.terraform_state_bucket_arn]
  }
}

resource "aws_iam_policy" "oidc_grafana" {
  name   = local.name_iam_policy_oidc_grafana
  policy = data.aws_iam_policy_document.oidc_grafana.json
}

resource "aws_iam_role_policy_attachments_exclusive" "oidc_grafana" {
  role_name = aws_iam_role.oidc_grafana.name
  policy_arns = [
    aws_iam_policy.oidc_grafana.arn,
  ]
}
