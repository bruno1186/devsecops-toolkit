# Policy as Code (OPA/Rego) para uso com Conftest sobre planos Terraform.
# Bloqueia buckets S3 sem bloqueio de acesso publico.
#
# Uso:
#   terraform show -json plan.out > plan.json
#   conftest test plan.json --policy policies/

package main

deny[msg] {
  resource := input.resource_changes[_]
  resource.type == "aws_s3_bucket"
  not has_public_access_block(resource.name)
  msg := sprintf("Bucket S3 '%s' precisa de aws_s3_bucket_public_access_block", [resource.name])
}

has_public_access_block(bucket_name) {
  block := input.resource_changes[_]
  block.type == "aws_s3_bucket_public_access_block"
  contains(block.name, bucket_name)
}
