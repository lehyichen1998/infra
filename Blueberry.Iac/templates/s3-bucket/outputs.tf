output "registry" {
  value = {
    s3_bucket_arn = module.s3_bucket.registry.arn
    s3_bucket_id  = module.s3_bucket.registry.id
    s3_bucket_region     = module.s3_bucket.registry.region
  }
}
