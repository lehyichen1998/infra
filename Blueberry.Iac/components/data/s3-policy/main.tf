resource "aws_s3_bucket_policy" "bucket" {
  bucket = var.s3_bucket_id
  policy = var.s3_bucket_policy
}
