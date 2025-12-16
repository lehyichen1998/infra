variable "bucket_name" {
  type        = string
  description = "The name of the S3 bucket"
}

variable "force_destroy" {
  type        = bool
  description = "Whether to force destroy the S3 bucket"
  default     = false
}

variable "object_lock_enabled" {
  type        = bool
  description = "Whether to enable object lock for the S3 bucket"
  default     = true
}

variable "block_public_acls" {
  type        = bool
  description = "Whether to block public ACLs for the S3 bucket"
  default     = true
}

variable "block_public_policy" {
  type        = bool
  description = "Whether to block public policies for the S3 bucket"
  default     = true
}

variable "ignore_public_acls" {
  type        = bool
  description = "Whether to ignore public ACLs for the S3 bucket"
  default     = true
}

variable "restrict_public_buckets" {
  type        = bool
  description = "Whether to restrict public buckets for the S3 bucket"
  default     = true
}

variable "s3_bucket_policy" {
  type        = string
  description = "The policy for the S3 bucket"
  default     = null
}
