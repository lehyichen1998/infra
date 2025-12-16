# Blueberry S3 Bucket Template

This template provisions the required AWS infrastructure components for setting up a secure S3 bucket configuration for Blueberry services.

## Components Created

### Data

- 1 S3 bucket with configurable settings
- 1 S3 bucket public access block configuration
- 1 S3 bucket policy

## Usage

```hcl
module "s3_bucket" {
  source = "../../templates/s3-bucket"
  bucket_name             = "my-blueberry-bucket"
  force_destroy           = false
  object_lock_enabled     = true
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
```

## Variables

| Variable | Type | Required | Default | Description |
|----------|------|----------|---------|-------------|
| `bucket_name` | string | Yes | - | The name of the S3 bucket |
| `force_destroy` | bool | No | `false` | Whether to force destroy the S3 bucket |
| `object_lock_enabled` | bool | No | `true` | Whether to enable object lock for the S3 bucket |
| `block_public_acls` | bool | No | `true` | Whether to block public ACLs for the S3 bucket |
| `block_public_policy` | bool | No | `true` | Whether to block public policies for the S3 bucket |
| `ignore_public_acls` | bool | No | `true` | Whether to ignore public ACLs for the S3 bucket |
| `restrict_public_buckets` | bool | No | `true` | Whether to restrict public buckets for the S3 bucket |

## Outputs

| Output | Type | Description |
|--------|------|-------------|
| `registry.s3_bucket_arn` | string | The ARN of the created S3 bucket |
| `registry.s3_bucket_id` | string | The ID of the created S3 bucket |

| `registry.s3_bucket_region` | string | The region of the created S3 bucket |
