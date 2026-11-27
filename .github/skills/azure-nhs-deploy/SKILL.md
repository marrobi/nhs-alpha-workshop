---
name: azure-nhs-deploy
description: 'Use when deploying an NHS service to Azure with Terraform: writing the Terraform for the architecture, the security gate before apply, configuring App Service, Key Vault or Application Insights, and the first deployment.'
---

# Azure NHS Deploy — Terraform to Azure UK South

This skill provides step-by-step guidance for deploying an NHS service to Azure using Terraform. All infrastructure uses Azure UK South for data sovereignty compliance. Azure and Terraform are fixed in this kit. The application build, package and startup commands depend on the language and framework, so they are in the implementation skill for the tech stack (for the current stack, `fastapi-react-azure`).

## When to Use

- Scaffolding Terraform for a new NHS service
- Deploying infrastructure with `terraform apply`
- Configuring App Service settings, Key Vault, or Application Insights
- Troubleshooting Azure deployment failures

## Naming

All resource names use `var.app_name` and `var.environment`, so that more than one alpha can share a subscription. Examples: `rg-{app_name}-{env}`, `app-{app_name}-{env}`, `kv-{app_name}-{env}`. The resources come from the architecture (see "Cover the Full Architecture").

## Deployment Steps

### 1. Scaffold Terraform

Create `infra/` with `main.tf`, `variables.tf`, `outputs.tf`. Define:
- `variable "app_name"` — required, the service name
- `variable "environment"` — default `"dev"`
- All `azurerm` resources using `"${var.app_name}-${var.environment}"` naming

### 2. Initialise and Plan

```bash
cd infra
terraform init
terraform plan -var="app_name=my-service" -out=tfplan
```

### 3. Check the security gate and review the plan before applying

Check the security gate (see "Security Gate" below). If it is not met, stop and tell the user.


**Always read the `tfplan` output before running `apply`.** Resources being
destroyed or recreated without warning have delayed deployments — never apply a
plan you have not inspected.

Generate a machine- and human-readable view of the plan:

```bash
terraform show tfplan            # full human-readable review of what will change
terraform show -no-color tfplan  # capture this output to summarise for the user
```

**The agent must summarise this plan back to the user and wait for explicit
confirmation before running `apply`.** Present the summary as:

- The final summary line, e.g. `Plan: 1 to add, 0 to change, 0 to destroy.`
- A short bullet list of every resource grouped by action, using the change symbols:
  - `+` create — a new resource
  - `~` update in place — safe change
  - `-` destroy — the resource will be **deleted**
  - `-/+` destroy and then create replacement — the resource will be **recreated**
    (existing data, such as Key Vault contents, may be lost)
- An explicit call-out of any `-` (destroy) or `-/+` (recreate) resources.

If anything is unexpectedly marked `-` or `-/+`, stop and investigate before
applying. Only proceed to apply once the user has confirmed the summary.

### 4. Apply

```bash
terraform apply tfplan
```

### 5. Build, Package and Deploy the Application

After slice 0b, the `deploy.yml` workflow does this step on each merge to `main` (see the `github-actions-pipeline` skill). Do it by hand only for the first deployment in slice 0b, or when the team agreed to deploy from VS Code because OIDC is not available.

Use the build, package, deploy and startup commands in the implementation skill for the tech stack. They depend on the language and framework.

### 6. Verify

```bash
curl "https://app-${APP_NAME}-dev.azurewebsites.net/api/health"
```

## Security Gate

Nothing is deployed until it is secure. Before each `terraform apply`, from VS Code or from a pipeline:

1. The NHS Quality Engineer has reviewed the Terraform that you will apply with the `azure-infrastructure-review` skill. The report is `docs/infra-security-review.md`, and it names the commit that it reviewed.
1. Before the **first** deployment (slice 0), the NHS Quality Engineer has also reviewed the scaffold with the `security-review` skill.
1. No Critical or High finding from these reviews is open.

If the Terraform changed after the review, the change needs a review first: issue F03 for the foundation changes, or issue S10 for a slice (see the `alpha-readiness-issues` skill).

## Cover the Full Architecture

The Terraform creates the whole architecture that the team agreed — no more and no less. The source is the **Components** table and the diagram in `docs/architecture/high-level-design.md`, and the ADRs. Do not use a fixed list of resources, and do not add resources that the architecture does not have.

1. For each row of the Components table, write the Terraform resource types in its "Terraform resource type" column.
1. Add the supporting resources that the row needs, from its other columns. Examples:
   - "Network access" is "Private endpoint only": the private endpoint, the private DNS zone and its VNet link, and the VNet and subnet if the architecture has them.
   - "Identity and roles" names a role: the managed identity and one role assignment for each role.
   - The component sends logs to monitoring that the architecture has: a diagnostic setting.
1. Add each external mock service in `docs/adr/001-dependency-strategy.md`.
1. If a component needs a resource that the Components table does not show, or the table does not agree with `.github/instructions/nhs-security.instructions.md`, stop and ask the NHS Architect to update the high-level design. Do not decide the architecture in Terraform.

Use RBAC authorisation for Key Vault, if the architecture has a Key Vault. Do not use `azurerm_key_vault_access_policy`.

### Check that the Terraform is complete

After `terraform plan -out=tfplan`, list the resources in the plan. Each line names one resource and what Terraform will do with it:

```bash
terraform show -no-color tfplan | grep -E '^ +# '
```

Make a table with one row for each row of the Components table: the component, the Terraform resource types that it needs, and whether each type is in the plan. Also list each resource in the plan that is not in the architecture. Put the table in the pull request description. If a component is missing, or the plan has a resource that the architecture does not have, fix it, or stop and ask the user. Do not open the pull request until the plan and the architecture agree.

## Rules

- Region: always `uksouth` — other regions might be allowd for development but production must be UK South
- Identity: always Managed Identity — never service principal secrets
- Secrets: always Key Vault — never hardcode or use app settings directly
- TLS: minimum 1.2, HTTPS only
- Tags: `project = var.app_name`, `environment = var.environment`
- Naming: always include `var.app_name` — multiple Alphas may share a subscription
- Security gate: never apply Terraform until the security gate passes
- Completeness: the plan matches the architecture in the high-level design (see "Cover the Full Architecture")
- Plan review: always inspect `tfplan` before `apply`, summarise it for the user,
  and wait for confirmation — never apply a plan with unexpected `-` (destroy) or
  `-/+` (recreate) changes
- External mock services: deploy each mock listed in `docs/adr/001-dependency-strategy.md` with the same network, identity and naming rules as the application (for example `app-${APP_NAME}-mock-<system>-dev`). Never expose a mock with real data — synthetic data only
- Runbook: keep a "What is mocked in this alpha" section in `docs/runbook.md` that matches ADR-001

## References

- [Terraform azurerm provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Azure App Service docs](https://learn.microsoft.com/azure/app-service/)
