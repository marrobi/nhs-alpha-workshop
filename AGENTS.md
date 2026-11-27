# NHS Service — Copilot Coding Agent Context

## Quality Expectations

**All code must be production-quality.** The GDS delivery phase does not affect code standards. Write fully tested, secure, accessible, and maintainable code. Never skip validation, error handling, security controls, tests, or accessibility. Do not take shortcuts.

## Rules

- **Do not create or update documentation files** (README, markdown docs, MKdocs, ADRs, etc.) unless the user explicitly requests it. Focus on code, tests, and infrastructure.
- **Working with people.** Follow the "Working with People" rules in `.github/copilot-instructions.md`: people decide, agents record, and generated content is a draft.
- **Stop and ask when a required tool is missing** — if a required component (MCP server, Playwright browser, CLI, or external service) is unavailable or fails, pause and ask the user how to proceed. See `.github/instructions/tool-availability.instructions.md`.

## Project Description

This is an NHS digital service built with GitHub Copilot agents. The service follows the NHS Design System and GDS Service Standard, deployed to Azure using Terraform.

The team delivers it in a 2-day workshop or over several weeks. See `.github/instructions/delivery-mode.instructions.md` for the mode and the schedule, and `docs/README.md` for the phases.

## Tech Stack

See `.github/instructions/tech-stack.instructions.md` for current technology choices. Security rules in `.github/instructions/nhs-security.instructions.md`; organisational standards in `.github/instructions/org-standards.instructions.md`; coding standards in `.github/copilot-instructions.md`.

## Repository Structure

```
├── app/                    # Backend application (see tech-stack.instructions.md)
│   ├── routers/            # API route modules
│   ├── middleware/          # Application middleware
│   └── main.py             # App entrypoint
├── frontend/               # Frontend application (see tech-stack.instructions.md)
│   ├── src/
│   │   ├── components/     # UI components (NHS Design System)
│   │   ├── pages/          # Page components
│   │   └── App.tsx         # Root component
│   ├── package.json
│   └── vite.config.ts
├── user_stories/           # User stories generated from journeys (design phase)
│   ├── story-NNN-slug.md   # One file per story with acceptance criteria
│   └── backlog.md          # Build backlog: slices, their dependencies and their GitHub issue numbers
├── mocks/                  # External mock services listed in docs/adr/001-dependency-strategy.md (never in app/)
├── scripts/
│   └── export-diagrams.sh  # Export .drawio and .mmd diagrams to PNG
├── tests/
│   ├── unit/               # Backend unit tests
│   ├── integration/        # API integration tests
│   ├── e2e/                # Browser tests
│   └── performance/        # Load tests
├── infra/                  # Terraform configuration
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars
├── discovery/
│   └── inputs/             # Existing work the team brings in (documents, designs, code). Agents read it only
├── docs/
│   ├── README.md           # Kit overview: phases, agents and skills
│   ├── playbooks/          # 2-day workshop and multi-week playbooks
│   ├── alpha-readiness-issues/ # Hardening and assessment issue files
│   ├── architecture/       # High-level design and architecture diagrams
│   ├── adr/                # One Architectural Decision Record for each decision (ADR-001: dependency strategy)
│   ├── packs/              # Stakeholder packs: discovery playback, show and tell, milestone
│   ├── clinical-safety/    # DCB0129 hazard log, safety case
│   └── dpia/               # Data Protection Impact Assessment
├── .github/
│   ├── agents/             # Custom Copilot agents
│   ├── instructions/       # Auto-applied coding instructions
│   ├── skills/             # Agent skills (SKILL.md folders)
│   └── workflows/          # GitHub Actions
├── AGENTS.md               # This file — Copilot Coding Agent context
├── requirements.txt        # Backend dependencies
└── .gitignore
```

## Build, Test, and Lint Commands

```bash
# Install backend dependencies
pip install -r requirements.txt

# Install frontend dependencies
cd frontend && npm ci && cd ..

# Run the backend locally
uvicorn app.main:app --reload --port 8000

# Run the frontend dev server
cd frontend && npm run dev

# Run backend tests
pytest

# Run unit tests only
pytest tests/unit/

# Run integration tests only
pytest tests/integration/

# Run E2E tests
pytest tests/e2e/ --browser chromium

# Run backend linter
ruff check . && ruff format --check .

# Run frontend linter
cd frontend && npm run lint

# Terraform
cd infra && terraform init && terraform plan

# Validate the CI workflow locally (nektos/act, installed by the Dev Container)
act pull_request --workflows .github/workflows/ci.yml

# Export diagrams to PNG (draw.io and Mermaid)
scripts/export-diagrams.sh docs/architecture
```


