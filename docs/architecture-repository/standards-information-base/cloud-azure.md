# Azure adapter

Defaults when the SoAW says `cloud: azure`. Client mandated standards override these. Record any override in an ADR.

- IaC: Terraform with the `azurerm` provider, or Bicep if the client standardizes on it. State in an Azure Storage backend with locking.
- Compute: Azure Functions or Container Apps. App Service only if the client already runs it.
- API edge: Azure API Management.
- Data: Azure SQL or Cosmos DB. Azure Data Explorer for telemetry style data.
- Messaging: Service Bus for commands, Event Grid for notifications.
- Identity: Entra ID. Managed identities for service to service.
- Secrets: Key Vault, referenced at runtime.
- Observability: Application Insights and Log Analytics.
- Naming: `<org>-<app>-<env>-<region>-<type>` unless the client has a convention.
- Tags on every resource: `app`, `env`, `owner`, `cost-center`, `managed-by`.
- Plan command: `terraform plan -out=tfplan` or `az deployment group what-if`.
- Pipeline auth: OIDC federated credentials. No stored secrets.
