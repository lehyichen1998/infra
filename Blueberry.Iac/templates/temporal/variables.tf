variable "namespace_name" {
  description = "The name of the Temporal namespace to create. Do not include environment name in the namespace name."
  type        = string
}

variable "environment" {
  type        = string
  description = "The deployment environment."

  validation {
    condition     = contains(["staging", "production"], var.environment)
    error_message = "Invalid environment specified. Allowed values are: staging, production."
  }
}

variable "custom_search_attributes" {
  description = <<EOT
A map of custom search attributes to create.
The key is the search attribute name (e.g., "MasterId", "ClientEmail").
The value is the search attribute type (e.g., "Keyword", "KeywordList", "Int", "Datetime", "Text", "Bool", "Double").
See https://docs.temporal.io/search-attribute for more details on search attributes.
Example:
{
  "MasterId"  = "Keyword",
  "ClientId"  = "Keyword",
  "Amount"    = "Double",
  "CreatedAt" = "Datetime"
}
EOT
  type        = map(string)
  default     = {}

  validation {
    condition = alltrue([
      for type_val in values(var.custom_search_attributes) :
      contains(["Bool", "Datetime", "Double", "Int", "Keyword", "KeywordList", "Text"], type_val)
    ])
    error_message = "Invalid search attribute type provided. Allowed types are: Bool, Datetime, Double, Int, Keyword, KeywordList, Text."
  }
}

variable "temporal_pki_secret_prefix" {
  description = "The prefix for the Temporal PKI secrets in AWS Secrets Manager. For example BBMTech.Treasury__"
  type        = string
}
