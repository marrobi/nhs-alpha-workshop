# High-level design: [service name]

<!-- Copy this file to docs/architecture/high-level-design.md. Delete this comment. Keep the headings: agents find the sections by their names. -->

**Status**: Draft / Reviewed
**Last updated**: [YYYY-MM-DD]
**Reviewed by**: [name and role, and the date]

> **Draft, AI-generated, not yet checked.** Remove this line when a named person has reviewed the document.

The high-level design (HLD) gives the overall design of the service. It is a living document: the team reviews it, and updates it when the design changes. It does not record decisions. Each decision has its own Architecture Decision Record (ADR) in `docs/adr/`. The "Decisions" section links to them.

## Summary

[3 to 6 sentences in Simplified Technical English for stakeholders. What the service does, who uses it, the main parts and where it runs. No file paths, identifiers or product version numbers]

## Context and scope

- **Problem**: [one sentence from discovery/scenarios/scenario.md]
- **Steer**: [the priority journey, the riskiest assumption and the first slice candidate, from the "Steer" section of discovery/discovery-notes.md]
- **In scope for the alpha**: [list]
- **Out of scope**: [list]

## Users

| User | Persona | What they do with the service | Interface |
|---|---|---|---|
| [user type] | [persona name] | [task] | Web pages / API only |

## Existing systems and code

[What the team already has, from discovery/inputs/ and the interface register: existing code, services and data. Say what the alpha reuses, changes or replaces. Write "None" if there is nothing]

## Architecture overview

![Architecture](architecture.png)

[2 or 3 sentences that explain the diagram. Source: architecture.drawio]

## Components

Each component in the diagram has one row, and each row is a component in the diagram. The rows below are examples. Keep only the components that this architecture has. The NHS Service Builder writes the Terraform from this table.

| Component | Purpose | Azure resource | Terraform resource type | Network access | Identity and roles | ADR |
|---|---|---|---|---|---|---|
| Web app | Serves the API and the pages | App Service (Linux) and App Service plan | `azurerm_linux_web_app`, `azurerm_service_plan` | Public HTTPS only. VNet integration for outbound | User-assigned managed identity | ADR-NNN |
| Secrets | Stores secrets | Key Vault | `azurerm_key_vault` | Private endpoint only | `Key Vault Secrets User` for the web app identity | ADR-NNN |
| Monitoring | Logs, traces and metrics | Application Insights and Log Analytics workspace | `azurerm_application_insights`, `azurerm_log_analytics_workspace` | [private link scope or public ingestion, and the reason] | [roles] | ADR-NNN |
| Network | Isolates the data services | VNet, subnets, private DNS zones | `azurerm_virtual_network`, `azurerm_subnet`, `azurerm_private_dns_zone` | — | — | ADR-NNN |
| [data store] | [purpose] | [resource] | [type] | Private endpoint only | [data-plane role] | ADR-NNN |
| [external mock service] | [the mock for system IF-NN] | [resource] | [type] | [access] | [identity] | ADR-001 |

## Journeys to the technical design

| Journey | Steps | Pages | API endpoints | Data entities |
|---|---|---|---|---|
| [journey name] | [steps] | [routes] | [method and path] | [entities] |

### API endpoints

| Method | Path | Purpose | Journey |
|---|---|---|---|
| GET | `/health` | Health check | — |

### Data model

| Entity | Key fields | Personal or health data | Notes |
|---|---|---|---|
| [entity] | [fields] | Yes / No | [validation, NHS number as a 10-digit string] |

## Integrations

[Each external system, its alpha approach (real, sandbox, mock or not used) and the configuration setting for its base URL. The full strategy is in ADR-001: dependency strategy]

## Security and data protection

[Identity, network isolation, encryption, secrets, audit logging, and where personal and health data is stored. Follow .github/instructions/nhs-security.instructions.md]

## Operation

[Availability target, recovery point objective (RPO), recovery time objective (RTO), backups, monitoring and alerting. Follow .github/instructions/org-standards.instructions.md]

## Decisions

Each row links to one ADR. Each decision point in this design must have an ADR. A row without an ADR is a gap.

| ADR | Decision | Status |
|---|---|---|
| [ADR-001](../adr/001-dependency-strategy.md) | Dependency strategy: what is real, sandbox or mock in the alpha | Proposed |
| [ADR-NNN](../adr/NNN-topic.md) | [one sentence] | Proposed / Accepted |

## Journey priority

[The journey order, with the riskiest assumption first, and the reason for each position]

## NHS constraints

[UK hosting, NHS Design System, WCAG 2.2 AA, UK GDPR Article 9, DCB0129, and other constraints that shaped the design]

## Open questions

[Links to the Q- rows in discovery/open-questions.md that affect the design]

## Change history

| Date | Change | Changed by |
|---|---|---|
| YYYY-MM-DD | First draft | NHS Architect agent |
