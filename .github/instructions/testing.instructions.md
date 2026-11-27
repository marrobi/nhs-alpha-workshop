---
applyTo: "**/tests/**,**/test_*,**/*_test.py,**/conftest.py"
---

# Testing Standards

See `tech-stack.instructions.md` for the current test framework, file structure, fixtures, naming conventions, and run commands.

## Coverage

- Target: 80% coverage on lines, branches, functions

## Rules

- Never share mutable state between tests
- Never call real databases, APIs, or file systems in unit tests
- Use synthetic NHS data only (e.g. NHS number `999 000 0018`). Use published PDS test numbers only with the PDS sandbox
- All API routes must have at least one happy-path test
- Error paths must be tested (invalid input, missing resource)
- After making code changes, rebuild and restart the application before running tests — always verify tests run against the latest code, not a stale build

## Mocking Boundary

- **Unit tests**: MAY mock external dependencies (databases, APIs, file systems) using the mocking library of the test framework in `tech-stack.instructions.md` — this is standard isolation practice
- **Cloud services with no local emulator** (e.g. hosted AI/LLM APIs): unit tests MUST mock the SDK client using the test framework's mocking library (e.g. `unittest.mock.patch` for Python, `jest.mock` for JavaScript) — there is no alternative for local testing. An ADR authorising the integration is sufficient justification; a separate user story for the mock is not required. Integration tests should use the real service endpoint or be skipped with a clear reason if no sandbox exists
- **Integration tests**: MUST use real services, real test instances (e.g. test database, Azure sandbox, NHS sandbox), or an external mock service listed in `docs/adr/001-dependency-strategy.md`. Do not substitute with in-memory fakes
- **E2E tests**: MUST hit the real running application and its real backing services, NHS sandboxes, or the external mock services listed in `docs/adr/001-dependency-strategy.md` — no in-process mocking at this layer
- **Application code**: MUST never contain mock/stub implementations of external services. If a service client is needed, integrate with the real SDK and real configuration. Read the base URL of each external system from required configuration with no default value. If the real service is unavailable, the code must fail — not silently degrade
- **External mock services**: create one only when `docs/adr/001-dependency-strategy.md` lists the dependency as a mock (typically an NHS national system that needs onboarding the team cannot complete in the alpha). Build it as a separate service in `mocks/<system>/` from the published OpenAPI or FHIR specification, with synthetic data only. Never mock Azure platform services, authorisation checks, NHS number validation, clinical logic under test or audit logging
- **Local data stores**: run the real engine in a container. For parallel work, prefer one shared container with one database (or FHIR partition) for each worktree; the fallback and its reason are in `docs/adr/001-dependency-strategy.md`

## E2E Tests

- E2E tests must assert content correctness, not just element visibility
- Checking an element is visible does not verify it displays the correct data
- Assert expected text values, counts, or states — not just DOM presence
- Every page that displays dynamic data must have assertions verifying the rendered values match expected data
