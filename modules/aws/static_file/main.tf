# Create S3 bucket
resource "aws_s3_bucket" "website" {
  bucket = var.bucket_name # Unique name
}

# Config Permission
resource "aws_s3_bucket_ownership_controls" "website" {
  bucket = aws_s3_bucket.website.id
  rule {
    object_ownership = "BucketOwnerEnforced" # Config Owner own all objects
  }
}

resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.website.id
  index_document { suffix = "index.html" }
  error_document { key = "error.html" }
}

resource "aws_s3_object" "index" {
  bucket  = aws_s3_bucket.website.id
  key     = "index.html"
  content = <<EOF
  <html>
    <body>
      <h1>Hello from S3 Website</h1>
      <p>Bucket: ${aws_s3_bucket.website.bucket}</p>
    </body>
  </html>
  EOF

  content_type = "text/html"
}

resource "aws_s3_object" "error" {
  bucket  = aws_s3_bucket.website.id
  key     = "error.html"
  content = <<EOF
  <html>
    <body>
      <h1>404 - Not Found</h1>
      <p>The requested page doesn't exist.</p>
    </body>
  </html>
  EOF

  content_type = "text/html"
}

# Create CloudFront Origin Access Identity (OAI) for CloudFront read S3 bucket
resource "aws_cloudfront_origin_access_identity" "website" {
  comment = "OAI for ${var.bucket_name}"
}

# Create CloudFront Distribution
resource "aws_cloudfront_distribution" "website" {
  origin {
    domain_name = aws_s3_bucket.website.bucket_regional_domain_name
    origin_id   = "S3-${var.bucket_name}"

    s3_origin_config {
      origin_access_identity = aws_cloudfront_origin_access_identity.website.cloudfront_access_identity_path
    }
  }

  enabled             = true
  is_ipv6_enabled     = true
  default_root_object = "index.html"
  comment             = "CloudFront for ${var.bucket_name}"

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = "S3-${var.bucket_name}"

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }

    viewer_protocol_policy = "redirect-to-https"
    min_ttl                = 0
    default_ttl            = 3600
    max_ttl                = 86400
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }

  web_acl_id = null

  lifecycle {
    ignore_changes = [web_acl_id]
  }
}

# Config Bucket Policy - Grant read permission object in bucket for OAI
# Ensure only cloudfront has access permission to s3
resource "aws_s3_bucket_policy" "website" {
  bucket = aws_s3_bucket.website.id
  policy = data.aws_iam_policy_document.s3_policy.json
}

data "aws_iam_policy_document" "s3_policy" {
  statement {
    actions   = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.website.arn}/*"]

    principals {
      type        = "AWS"
      identifiers = [aws_cloudfront_origin_access_identity.website.iam_arn]
    }
  }
}

