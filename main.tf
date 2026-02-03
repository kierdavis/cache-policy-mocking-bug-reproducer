data "aws_cloudfront_cache_policy" "name_to_id" {
  name = "Managed-CachingOptimized"
}

output "name_to_id" {
  value = data.aws_cloudfront_cache_policy.name_to_id.id
}

data "aws_cloudfront_cache_policy" "id_to_name" {
  id = "658327ea-f89d-4fab-a63d-7e88639e58f6"
}

output "id_to_name" {
  value = data.aws_cloudfront_cache_policy.id_to_name.name
}
