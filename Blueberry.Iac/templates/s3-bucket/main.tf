module "s3_bucket" {
  source                  = "../../components/data/s3"
  bucket_name             = var.bucket_name
  force_destroy           = var.force_destroy
  object_lock_enabled     = var.object_lock_enabled
  block_public_acls       = var.block_public_acls
  block_public_policy     = var.block_public_policy
  ignore_public_acls      = var.ignore_public_acls
  restrict_public_buckets = var.restrict_public_buckets
}
