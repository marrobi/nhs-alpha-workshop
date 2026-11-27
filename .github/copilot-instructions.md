# NHS Service — Copilot Instructions

You are working on an NHS digital service. Follow these project-wide standards in every interaction.

## Quality Expectations

**"Alpha" refers to the [GDS delivery phase](https://www.gov.uk/service-manual/agile-delivery/how-the-alpha-phase-works) — it does NOT mean lower-quality code, incomplete implementations, or relaxed standards.** All code must be production-quality: fully tested, secure, accessible, and maintainable. Do not skip validation, error handling, security controls, tests, or accessibility requirements. Every standard in this file applies in full — no exceptions based on project phase.

## Product Context

This is a UK National Health Service (NHS) digital service following the [GDS Service Standard](https://www.gov.uk/service-manual/service-standard) (14 points) and [NHS Design System](https://service-manual.nhs.uk/design-system). See `.github/instructions/tech-stack.instructions.md` for the current technology stack.

## General Standards

- Write clean, readable code with meaningful names — prefer clarity over cleverness
- Follow existing patterns in the codebase before introducing new ones
- Keep functions small and focused — one function, one job
- Write tests alongside implementation — aim for 80%+ coverage
- Use type annotations on all function signatures
- Use async I/O for I/O-bound operations where the framework supports it
- Handle errors explicitly — never swallow errors silently
- Follow the style guide and use the linter and formatter that `.github/instructions/tech-stack.instructions.md` names
- **No silent fallback values** — never provide fallback/default values for required configuration (env vars, URLs, secrets). Code must fail explicitly with a clear error when a dependency is missing. Read required settings in a way that fails when they are missing — for example `os.environ["VAR"]` in Python, not `os.environ.get("VAR", "default")`; in JavaScript, validate and throw instead of using `||` fallbacks.
- **No unauthorised mocking of services** — do not mock, stub, or fake cloud services, NHS APIs, databases, or other external dependencies unless `docs/adr/001-dependency-strategy.md` lists that dependency as an **external mock service**. An external mock is a separate service in `mocks/<system>/`, built from the published specification — never mock or stub code inside the application. The application always uses the real client and reads the base URL from required configuration, so it can point at the real system, an NHS sandbox or the external mock. Unit tests may mock external calls for isolation, but integration tests, E2E tests, and application code must use real services, real sandbox environments, or the external mock services listed in the ADR. If a dependency is unavailable, the code must fail — not silently degrade to a local substitute. Azure platform services, authorisation checks, NHS number validation, clinical logic under test and audit logging are never mocked outside unit tests. For cloud services with no local emulator (e.g. hosted AI/LLM APIs), see the Mocking Boundary in `testing.instructions.md` — an ADR authorising the integration is sufficient justification.
- **Stop and ask when a required tool is missing** — if a required component (MCP server, Playwright browser, CLI, or external service) is unavailable or fails, pause and ask the user how to proceed. See `.github/instructions/tool-availability.instructions.md`.

## Working with People

These rules apply to every agent and skill. Agents and skills do not repeat them.

- **Say what you will create** — before a step, tell the user the files and folders that you will create or change. When you finish, list what you created and changed.
- **Ask questions in one place** — ask the questions that block the current step all together, in one set. Add each other open question to `discovery/open-questions.md` with the `decision` skill. Do not keep questions in other documents.
- **People decide; agents record** — record a decision, a review or an agreement (`Reviewed`, `Agreed`, `Accepted`) only when a named person gives it. An agent can record it when that person tells it to in the chat: write the name, the role and the date, and add "Recorded by agent on the instruction of [name]" to the change history. Ask for the name. Do not assume that the person is the user.
- **Never claim a check that no person made** — do not write that a person, the team, users or clinicians checked, tested, validated, reviewed or agreed something unless a record names that person and the date. Label generated content "Draft, AI-generated, not yet checked" until a named person reviews it. Write "Not yet checked with [users, the team or the named role]" when no check is recorded.
- **Write for stakeholders in Simplified Technical English** — use the `simplified-technical-english` skill for text that stakeholders read. It says where this applies.

## NHS-Specific Rules

- **Never include real patient data** — use synthetic NHS numbers in the 999 range (e.g. `999 000 0018`), synthetic names, and placeholder dates
- **All user-facing pages must use `nhsuk-frontend` components** — see the [NHS Design System](https://service-manual.nhs.uk/design-system)
- **Follow the [NHS content style guide](https://service-manual.nhs.uk/content)** — plain English, short sentences, active voice
- **WCAG 2.2 Level AA is mandatory** — see [NHS accessibility guidance](https://service-manual.nhs.uk/accessibility)
- **Health data is UK GDPR special category (Art. 9)** — always consider data protection implications

## Retrieving Current Versions and Resources

Do **not** rely on memory or the indicative versions recorded in this repository for anything that changes over time — they may be out of date. Be explicit: when you need the latest version of a dependency, framework, or component library, or the current contents of a design system, API, or standard, **retrieve it from the web or an MCP server** before acting. Pin or use the exact value you resolve — never guess from memory.

This applies whenever you would otherwise assume a version number, component, prop, or API shape, regardless of the specific technology in use (the current stack is defined in `.github/instructions/tech-stack.instructions.md`). For example: look up the latest stable release from the authoritative package registry or release notes before pinning a dependency; check the live [NHS Design System](https://service-manual.nhs.uk/design-system) and the component library's own documentation for available components and their props; and consult the current published documentation for NHS APIs, FHIR profiles, and external standards.

If web access or the relevant MCP server is unavailable, say so explicitly rather than guessing a version, component, or API.

## Security

Follow `.github/instructions/nhs-security.instructions.md` (auto-applied to all files) for OWASP Top 10, secrets management, input validation, PII logging rules, and dependency pinning.

## Organisational Standards

Follow `.github/instructions/org-standards.instructions.md` (auto-applied to all files) for organisational policies that apply across all services — deployment strategy, data durability, test coverage thresholds, secret scanning, coding standards, and security requirements. Standards defined in `.github/instructions/org-standards.instructions.md` take precedence over any values hardcoded in other files.

## Infrastructure

Follow `.github/instructions/terraform-azure-nhs.instructions.md` (auto-applied to `infra/` and `.tf` files) for Terraform, Azure UK South, Managed Identity, and Key Vault standards.
