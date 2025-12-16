output "registry" {
  value = {
    arn    = aws_s3_bucket.bucket.arn
    id     = aws_s3_bucket.bucket.id
    region = aws_s3_bucket.bucket.region
  }
}
