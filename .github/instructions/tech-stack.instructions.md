---
applyTo: "**"
---

# Tech Stack Profile

This is the **single source of truth** for the current technology choices. All agents and instructions reference this file rather than hardcoding specific frameworks or platforms.

**Fixed in this kit:** Azure (UK South), GitHub (repository, Copilot, Actions) and Terraform (`azurerm`). Agents, skills and instructions can name them directly.

**Can change:** the languages, the frameworks, and the tools for testing, linting and performance. To change one, update this file and the files in "Key Files When Swapping". Other files read this file and do not name these choices.

## Current Stack

| Concern | Choice |
|---|---|
| **Backend** | Python 3.12 / FastAPI / Uvicorn |
| **Frontend** | React 18 / Vite / TypeScript / nhsuk-react-components |
| **Design System** | NHS.UK Frontend (`nhsuk-frontend` CSS + `nhsuk-react-components`) |
| **Database** |  PostgreSQL, SQL Server, CosmosDB, also consider Azure HDS FHIR when storing health data. |
| **Backend Testing** | pytest + httpx (unit/integration) |
| **Frontend Testing** | Vitest |
| **E2E Testing** | Playwright (Python) + axe-playwright-python |
| **Performance Testing** | k6 (JavaScript) |
| **IaC** | Terraform (`azurerm` provider) |
| **Hosting** | Azure App Service on Linux (UK South) |
| **Secrets** | Azure Key Vault via Managed Identity |
| **Monitoring** | Azure Application Insights |
| **Alerting & incident diagnosis** | Azure Monitor alert rules, plus Azure SRE Agent if the team has access (read-only, `Review` mode, UK South) — added in the harden phase by the Alerting & Azure SRE Agent alpha readiness issue |
| **CI/CD** | GitHub Actions |
| **Linting** | ruff (Python), ESLint (frontend) |

## Key Files When Swapping

These files name a language, framework or tool from the table above. Update them when that choice changes. All other files read this file, or use Azure, GitHub and Terraform only.

| If you change… | Update these files |
|---|---|
| Any choice | This file. `AGENTS.md` (repository structure and build commands). `.devcontainer/devcontainer.json` (base image, extensions, `postCreateCommand`) |
| Backend language or framework | The implementation skill (`fastapi-react-azure`: structure, scaffold, build, package and startup commands). `nhs-service-builder` agent. `github-actions-pipeline` (it reads this file, but check the CI jobs). `alpha-readiness-issues` and the agents, if you rename the implementation skill |
| Frontend framework | The implementation skill (`fastapi-react-azure`). `nhsuk-frontend.instructions.md` (`applyTo` file patterns) |
| Backend or frontend test tools | `automated-testing`. `nhs-synthetic-data` (fixture examples) |
| E2E test tool or its language | `playwright-nhs-e2e`. `demo-recording` (Playwright test code). `accessibility-audit` (axe). `nhs-quality-engineer` agent. `tool-availability.instructions.md` (examples) |
| Performance test tool | `performance-testing`. `performance.instructions.md` (`applyTo` patterns and the k6 examples; keep the targets) |
| Linter or formatter | This file only. The CI workflow and `AGENTS.md` read it |
| Database | This file only. The NHS Architect records the choice in an ADR |

Files that do not change for a language or tool change: the discovery skills and prompts, the domain agents (NHS Discovery Analyst, Delivery Lead, Architect, Product Owner, Clinical Safety, DPIA Advisor, Content Designer, Documentation, Engineer), and the Azure, GitHub and Terraform files (`azure-nhs-deploy`, `azure-infrastructure-review`, `azure-sre-agent`, `terraform-azure-nhs.instructions.md`, `nhs-security.instructions.md`, `nhs-architecture-design`, `nhs-adr-writer`).

When you change a choice, search the files that should not change for the old name, for example `grep -rniE "fastapi|pydantic|pytest" .github/agents .github/instructions .github/skills`. Each match outside the files in the table is a file to fix.

---

## Backend Implementation (FastAPI)

### API Route Structure

- Define routers in `app/routers/` using `APIRouter(prefix="/...", tags=["..."])`
- Use Pydantic models for all request/response schemas
- Use `async def` for route handlers — FastAPI is async-first
- Include routers in `app/main.py` with `app.include_router()`
- Use Pydantic models for input validation — FastAPI returns 422 automatically for invalid input
- Use a Pydantic validator for NHS number check digit validation
- Apply `slowapi` rate limiting to all API endpoints
- Frontend type definitions for API responses MUST use the exact field names from the corresponding Pydantic response model
- Do not rename, alias, or case-convert fields between backend and frontend without an explicit serialisation layer

### Security Middleware (FastAPI)

- Apply security headers middleware before any route handlers (CSP, HSTS, X-Content-Type-Options, X-Frame-Options)
- Configure strict Content Security Policy: `default-src 'self'`; allowlist only `nhsuk-frontend` CDN assets if used
- Apply `slowapi` rate limiting to all public-facing routes
- Enable CSRF protection on all state-changing routes (POST, PUT, DELETE)

### Secrets (Python / Azure)

- Use `os.environ["VARIABLE_NAME"]` for local development
- Use Azure Key Vault references for production: `@Microsoft.KeyVault(SecretUri=...)`
- Terraform outputs containing secrets must use `sensitive = true`

### Input Validation (FastAPI / React)

- Validate all user input at the route handler boundary using Pydantic models
- Never pass user input to `eval()`, `exec()`, `subprocess.run(shell=True)`, or f-string interpolation in queries
- Never use `dangerouslySetInnerHTML` with user-supplied content in React components

### Dependencies (Python)

- Pin exact versions in `requirements.txt` — no `>=` or `~=` ranges
- Run `pip audit` and resolve critical/high vulnerabilities before merging
- Configure Dependabot for automated security updates

---

## Frontend Implementation (React / nhsuk-react-components)

### Setup

- Install: `npm install nhsuk-react-components nhsuk-frontend`
- Import CSS in entry point: `import 'nhsuk-frontend/dist/nhsuk.css'`
- Import components individually: `import { Header, Footer, Button } from 'nhsuk-react-components'`

### Component Usage

- Always use `nhsuk-react-components` — never hand-code components that exist in the design system
- See [component list](https://github.com/NHSDigital/nhsuk-react-components#components) for available components
- Follow the prop patterns from the nhsuk-react-components docs, which mirror the [NHS Design System components](https://service-manual.nhs.uk/design-system/components)

### Layout

- Wrap pages in `<Header>` and `<Footer>` from nhsuk-react-components
- Set service name in the Header component
- Use NHS grid: `<Container>`, `<Row>`, `<Col width="two-thirds">`
- Include a skip link as the first element

### Forms

- Use `<Input>`, `<Radios>`, `<DateInput>`, `<Select>` components from nhsuk-react-components
- Use `<ErrorSummary>` at the top of the page on validation failure
- Use `error` prop on form components for inline error messages

---

## Testing Implementation (pytest)

### Framework

- pytest with httpx `AsyncClient` for FastAPI route testing
- pytest-anyio for async test support
- pytest-cov for coverage reporting

### File Structure

```
tests/
├── conftest.py          # Shared fixtures (test client, mock data)
├── unit/                # Unit tests mirror app/ structure
│   ├── test_health.py
│   └── test_<router>.py
├── integration/         # Integration tests for cross-module flows
├── e2e/                 # Playwright browser tests (playwright-nhs-e2e skill)
└── performance/         # k6 load tests (performance-testing skill)
```

### Fixtures

- Define shared fixtures in `conftest.py`
- Use `@pytest.fixture` with appropriate scope
- Always create a reusable `client` fixture for the FastAPI test client
- Mock external dependencies with `unittest.mock.patch` or `pytest-mock`

### Test Naming

- Files: `test_<module>.py`
- Functions: `test_<what>_<condition>_<expected>()`
- Example: `test_health_endpoint_returns_200()`

### Running

```bash
pytest                                          # All tests
pytest tests/unit/                              # Unit only
pytest --cov=app --cov-report=term-missing      # With coverage
pytest --cov=app --cov-fail-under=80            # Enforce threshold
```

### Rules

- Never use `@pytest.mark.skip` without a reason string
- Mock external dependencies with `unittest.mock.patch` or `pytest-mock`

---

## Infrastructure Implementation (Terraform / Azure)

### App Service

- `azurerm_linux_web_app` with Python 3.12 runtime stack
- Configure startup command: `uvicorn app.main:app --host 0.0.0.0 --port 8000`
