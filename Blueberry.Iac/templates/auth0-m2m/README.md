# Blueberry Auth0 Infrastructure Template

This template provisions the components for Blueberry M2M Auth0 applications.

## Prerequisites

- This module assumes that the Auth0 API has already been created.

## Components Created

- Auth0 M2M client with an authorized API

## Usage

```hcl
module "auth0_m2m" {
  source = "../../templates/auth0-m2m"
  client_name = ...
  client_description = ...
  api_identifier = ...
  scopes = ...
}
```
