# Temporal Namespace Terraform Module

This module provisions a complete Temporal namespace with all necessary security configurations, including TLS certificates, codec configurations, and search attributes.

## Features

- Creates a Temporal Cloud namespace with mTLS authentication
- Generates and manages TLS certificates and private keys
- Configures codec server settings for payload encryption
- Manages custom search attributes
- Provisions AWS Secrets Manager secrets for secure credential storage
- Configures namespace export sink (data backup) capabilities

## Prerequisites

- The Temporal Cloud Terraform Provider API key must be configured. This is already available in the GitHub organization-wide secrets, so no additional configuration is needed in repositories using this module.
- AWS provider configuration with appropriate permissions for Secrets Manager operations

## Usage

```hcl
module "temporal_namespace" {
  source = "github.com/Blueberry-Markets/Blueberry-Infra.git//Blueberry.Iac/templates/temporal"

  namespace_name             = "my-app"
  environment                = "production"  # or "staging"
  temporal_pki_secret_prefix = "BbmTech.MyApp__"

  # Optional: Custom search attributes
  custom_search_attributes = {
    "MasterId"    = "Keyword"
    "ClientEmail" = "Text"
  }
}
```

## Input Variables

| Name                         | Type        | Required | Description                                                               |
| ---------------------------- | ----------- | -------- | ------------------------------------------------------------------------- |
| `namespace_name`             | string      | Yes      | The name of the Temporal namespace to create (without environment suffix) |
| `environment`                | string      | Yes      | Environment (`staging` or `production`)                                   |
| `temporal_pki_secret_prefix` | string      | Yes      | Prefix for Temporal PKI and Codec secrets in AWS Secrets Manager          |
| `custom_search_attributes`   | map(string) | No       | Map of custom search attributes and their types                           |

### Valid Search Attribute Types

- `Bool`
- `Datetime`
- `Double`
- `Int`
- `Keyword`
- `KeywordList`
- `Text`

## Environment Differences

These differences are automatically handled by the module.

### Production

- Data retention period: 30 days
- Codec server endpoint: `https://temporalcodec.blueberrytechnologies.io`
- S3 Export is enabled by default

### Staging

- Data retention period: 7 days
- Codec server endpoint: `https://staging.temporalcodec.blueberrytechnologies.io`
- S3 Export is disabled by default

## Resources Created

### Temporal Cloud Resources

- Namespace with mTLS authentication enabled
- Custom search attributes (if specified)
- Export sink configuration for data backups (if production)

### AWS Resources

1. Secrets Manager Secrets:
   - `{prefix}TemporalPrivateKey`: TLS private key
   - `{prefix}TemporalClientCertificate`: TLS client certificate
   - `{prefix}TemporalCodecConfig`: Codec server configuration

### TLS Resources

- CA private key and self-signed certificate
- Client private key and certificate signed by the CA

## Outputs

The namespace endpoint information is available in the Temporal Cloud Console after provisioning. The mTLS credentials are stored in AWS Secrets Manager using the provided prefix. This module does not output anything that you can reuse in your terraform code.

## Security Considerations

- All sensitive data (private keys, certificates) is stored in AWS Secrets Manager
- mTLS is enforced for all connections to the namespace
- Payload encryption is configured using the codec server
- Data retention policies are enforced based on the environment

## Notes

- The namespace name will be automatically suffixed with the environment (e.g., `my-app-production`)
- The module handles certificate rotation with early renewal set to 28 days before expiration
- Certificates are valid for 180 days
- Export sink is configured to backup namespace data to S3 only in production
