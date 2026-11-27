# Phases

The kit has one method and two schedules. This page gives the method: the phases, the agents, the skills and the outputs. Each playbook gives a schedule for the same phases.

- [2-day workshop playbook](workshop-2-day/README.md)
- [Multi-week playbook](multi-week/README.md)

## Phases table

| Phase | Goal | Role agents | Skills | Main outputs | 2-day workshop | Multi-week |
|---|---|---|---|---|---|---|
| Discovery | Understand the problem, the users and the journeys before you design a solution | NHS Discovery Analyst, NHS Delivery Lead, NHS Clinical Safety, NHS DPIA Advisor | `start-project`, `problem-statement`, `m365-researcher-personas`, `personas`, `persona-slides`, `user-journeys`, `discovery-plan`, `workshop-prep`, `workshop-to-actions`, `decision`, `raid-and-traceability`, `interface-register`, `access-tracker`, `weekly-status`, `stakeholder-pack`, `simplified-technical-english`, `marp-slides` | `discovery/scenarios/scenario.md`, `discovery/personas/persona-report.md`, `discovery/user_journeys/data/journey-*.md`, `discovery/plan.md`, the logs in `discovery/`, `docs/packs/YYYY-MM-DD-discovery-playback.md` | Pre-work | Discovery weeks |
| Design | Review the high-level design, accept one ADR for each decision (including the dependency strategy), and agree the user stories and the slices | NHS Architect, NHS Product Owner | `nhs-architecture-design`, `nhs-adr-writer`, `simplified-technical-english`, `engineering-review` (Decide mode), `nhs-user-stories`, `nhs-product-backlog`, `decision` (collate mode) | `docs/architecture/high-level-design.md`, one ADR for each decision in `docs/adr/` (ADR-001 is the dependency strategy), `docs/architecture/architecture.drawio` and `.png`, `user_stories/story-NNN-*.md` with build context, `user_stories/backlog.md`, one GitHub issue for each slice | Day 1 | Sprint 0 |
| Build | Build slice 0 (scaffold and CI, the security gate, then deployment), then one slice at a time as a pull request, and review each slice. The slice is the unit of delivery and review | NHS Service Builder, NHS Quality Engineer, NHS Content Designer, NHS Delivery Lead | `fastapi-react-azure`, `automated-testing`, `playwright-nhs-e2e`, `github-actions-pipeline`, `azure-nhs-deploy`, `azure-infrastructure-review`, `security-review`, `nhs-synthetic-data`, `engineering-review` (Review mode), `visual-qa`, `stakeholder-pack` (show and tell) | `app/`, `frontend/`, `infra/`, `mocks/`, `tests/`, `.github/workflows/`, `docs/infra-security-review.md`, `docs/packs/` | Day 1 | Sprints |
| Harden | Run the foundation issues once, then the readiness loop after each slice: tests, security, operations and compliance evidence | NHS Delivery Lead, NHS Service Builder, NHS Quality Engineer, NHS Clinical Safety, NHS DPIA Advisor | `alpha-readiness-issues`, `github-actions-pipeline`, `code-quality-review`, `security-review`, `azure-sre-agent`, `azure-infrastructure-review`, `accessibility-audit`, `performance-testing`, `dcb0129-hazard-log`, `nhs-dpia`, `demo-recording` | `docs/alpha-readiness-issues/foundation/`, `docs/alpha-readiness-issues/slice-N/`, `tests/e2e/`, `tests/performance/`, `docs/runbook.md`, `docs/clinical-safety/hazard-log.md`, `docs/dpia/dpia.md`, `docs/demo/demo-script.md` | Day 2 | After each slice |
| Assess | Collect the evidence for the GDS service assessment and play it back | NHS Quality Engineer, NHS Delivery Lead, NHS Documentation | `gds-service-standard`, `stakeholder-pack` (milestone), `marp-slides` | `docs/gds-assessment.md`, the documentation site | Day 2 | Before the assessment |

## Branches and pull requests

The agents create the branches, commit each verified story and open the pull requests. People review and merge. Start each branch from an up-to-date `main`. A reviewer gives the pull request number, not commit SHAs: the NHS Quality Engineer finds the commits with `gh`.

| Work | Branch | Pull request | Merge |
|---|---|---|---|
| Discovery | `discovery` | One pull request. Stakeholders review it at the playback or sign-off | Before the design phase |
| Design: high-level design, ADRs, stories and backlog | `design` | One pull request | Before slice 0 |
| Slice 0a and 0b | `slice-0-scaffold`, `slice-0-deploy` | One pull request each | After the review, CI and the security gate |
| Each slice | `slice-N-short-name` | One pull request for each slice | After the review and CI |
| Fixes after visual QA | `slice-N-fixes` | One pull request | After CI |
| Readiness issues | Made by the Copilot coding agent | One pull request for each issue | After review and CI |

## Rules for all phases

- Agents propose. People decide. Agents follow the "Working with People" rules in [copilot-instructions.md](../../.github/copilot-instructions.md): they say what they will create, ask questions in one place, record only what a named person agreed, and label generated content as a draft.
- The slice is the unit of delivery and review. See "Complete a Slice or Move Its Stories" (Step 6b of the `nhs-product-backlog` skill) for when a slice is complete.
- Nothing is deployed before the security gate in the `azure-nhs-deploy` skill passes.
- Use synthetic data only. Never use real patient data.
- Mock only what `docs/adr/001-dependency-strategy.md` lists. A mock is a separate service, never code in the application.
- Export each diagram to PNG with `scripts/export-diagrams.sh` after each change, and check the PNG. Use the official Azure icons for Azure resources.
- Keep the high-level design, the hazard log, the data protection impact assessment (DPIA) and the architecture decision records (ADRs) current in each phase. Do not leave them to the end.
- Read `.github/instructions/tech-stack.instructions.md` for the technology choices. Do not assume a technology.
- Read `.github/instructions/delivery-mode.instructions.md` for the mode and the schedule. Do not assume a schedule. Use the `start-project` skill to change it.
