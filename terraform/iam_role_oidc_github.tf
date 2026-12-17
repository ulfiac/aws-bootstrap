data "aws_iam_policy_document" "assume_role_policy_oidc_github" {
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
        "repo:ulfiac/infra:environment:github"
      ]
    }

    principals {
      identifiers = [aws_iam_openid_connect_provider.oidc_gha.arn]
      type        = "Federated"
    }
  }
}

resource "aws_iam_role" "oidc_github" {
  assume_role_policy = data.aws_iam_policy_document.assume_role_policy_oidc_github.json
  name               = local.name_iam_role_oidc_github
}

data "aws_iam_policy_document" "oidc_github" {
  statement {
    sid    = "TerraformStateS3"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject",
    ]
    resources = ["${module.tf_state_bucket_us_east_2.terraform_state_bucket_arn}/github/*"]
  }

  statement {
    sid       = "TerraformStateS3List"
    effect    = "Allow"
    actions   = ["s3:ListBucket"]
    resources = [module.tf_state_bucket_us_east_2.terraform_state_bucket_arn]
  }
}

resource "aws_iam_policy" "oidc_github" {
  name   = local.name_iam_policy_oidc_github
  policy = data.aws_iam_policy_document.oidc_github.json
}

resource "aws_iam_role_policy_attachments_exclusive" "oidc_github" {
  role_name = aws_iam_role.oidc_github.name
  policy_arns = [
    aws_iam_policy.oidc_github.arn,
  ]
}
