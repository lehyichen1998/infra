# Blueberry Lambda Template
This template provisions the required AWS infrastructure components for deploying Lambda functions for Blueberry services.
## Prerequisites
- Existing VPC (if Lambda requires VPC access)
- IAM permissions to create Lambda functions and related resources
## Components Created
### VPC Networking Resources
- VPC subnets configuration
- Route tables and routing rules
- Security groups with appropriate access rules
- Network ACLs (optional)
- VPC endpoints (optional)

### Security
- IAM policies following least privilege principle
- Security group (if VPC access is required)
## Usage
```hcl
module "lambda-private-network" {
  source = "../../templates/lambda-private-network"
  vpc_name = "my-vpc"
  project_name = "my-project"
  cidr_blocks = ["10.0.0.0/16", "10.1.0.0/16", "10.2.0.0/16"]
}
```