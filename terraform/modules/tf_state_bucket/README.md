# tf_state_bucket

Terraform module to create s3 bucket to contain terraform state.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| terraform | 1.17.3 |
| aws | 6.75.0 |

## Providers

| Name | Version |
|------|---------|
| aws | 6.75.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_s3_bucket.terraform_state_bucket](https://registry.terraform.io/providers/hashicorp/aws/6.75.0/docs/resources/s3_bucket) | resource |
| [aws_s3_bucket_lifecycle_configuration.terraform_state_bucket](https://registry.terraform.io/providers/hashicorp/aws/6.75.0/docs/resources/s3_bucket_lifecycle_configuration) | resource |
| [aws_s3_bucket_ownership_controls.terraform_state_bucket](https://registry.terraform.io/providers/hashicorp/aws/6.75.0/docs/resources/s3_bucket_ownership_controls) | resource |
| [aws_s3_bucket_policy.terraform_state_bucket](https://registry.terraform.io/providers/hashicorp/aws/6.75.0/docs/resources/s3_bucket_policy) | resource |
| [aws_s3_bucket_public_access_block.terraform_state_bucket](https://registry.terraform.io/providers/hashicorp/aws/6.75.0/docs/resources/s3_bucket_public_access_block) | resource |
| [aws_s3_bucket_server_side_encryption_configuration.terraform_state_bucket](https://registry.terraform.io/providers/hashicorp/aws/6.75.0/docs/resources/s3_bucket_server_side_encryption_configuration) | resource |
| [aws_s3_bucket_versioning.terraform_state_bucket](https://registry.terraform.io/providers/hashicorp/aws/6.75.0/docs/resources/s3_bucket_versioning) | resource |
| [aws_caller_identity.current](https://registry.terraform.io/providers/hashicorp/aws/6.75.0/docs/data-sources/caller_identity) | data source |
| [aws_iam_policy_document.terraform_state_bucket](https://registry.terraform.io/providers/hashicorp/aws/6.75.0/docs/data-sources/iam_policy_document) | data source |
| [aws_region.current](https://registry.terraform.io/providers/hashicorp/aws/6.75.0/docs/data-sources/region) | data source |

## Inputs

No inputs.

## Outputs

| Name | Description |
|------|-------------|
| terraform\_state\_bucket\_arn | The ARN of the Terraform state S3 bucket |
| terraform\_state\_bucket\_name | The name of the Terraform state S3 bucket |
<!-- END_TF_DOCS -->

## Updating This README

Run the following command to update the inputs & outputs documentation:

```shell
terraform-docs markdown . --anchor=false --output-file=README.md
```
