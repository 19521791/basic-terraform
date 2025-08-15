output "website_url" {
  value = aws_cloudfront_distribution.website.domain_name
}

output "douglus-test-cicd" {
  value = aws_s3_bucket.website.id
}
