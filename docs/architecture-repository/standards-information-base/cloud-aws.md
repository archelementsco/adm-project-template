# AWS adapter

Defaults when the SoAW says `cloud: aws`. Client mandated standards override these. Record any override in an ADR.

- IaC: Terraform with the `aws` provider, or CDK in TypeScript if the client standardizes on it. State in S3 with locking.
- Compute: Lambda or ECS Fargate.
- API edge: API Gateway.
- Data: RDS Postgres or DynamoDB.
- Messaging: SQS for commands, EventBridge for events.
- Identity: IAM roles per service with least privilege. Cognito or the client IdP for users.
- Secrets: Secrets Manager or SSM Parameter Store, read at runtime.
- Observability: CloudWatch logs, metrics, alarms. X Ray for tracing.
- Tags on every resource: `app`, `env`, `owner`, `cost-center`, `managed-by`.
- Plan command: `terraform plan -out=tfplan` or `cdk diff`.
- Pipeline auth: OIDC role assumption. No access keys.
