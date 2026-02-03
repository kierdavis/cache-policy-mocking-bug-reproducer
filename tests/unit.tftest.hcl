mock_provider "aws" {}

run "main" {
  command = plan

  override_data {
    target = data.aws_cloudfront_cache_policy.name_to_id
    values = {
      id = "MOCK-ID"
    }
  }

  override_data {
    target = data.aws_cloudfront_cache_policy.id_to_name
    values = {
      name = "MOCK-NAME"
    }
  }

  assert {
    condition     = data.aws_cloudfront_cache_policy.name_to_id.id == "MOCK-ID"
    error_message = "..."
  }

  assert {
    condition     = data.aws_cloudfront_cache_policy.id_to_name.name == "MOCK-NAME"
    error_message = "..."
  }
}
