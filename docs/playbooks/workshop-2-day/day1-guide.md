# Day 1 — Design and Build with Copilot

## Overview

Day 1 assumes **discovery has already been completed** using the discovery toolkit in this repository. You should arrive with a scenario, personas, and user journeys already produced. Day 1 is about designing the architecture, generating user stories from the journeys, recommending slices, recording architectural decisions as ADRs, building slice 0 (scaffold, CI and deployment), and then building the first slice. **The slice is the unit of delivery.** A 2-day workshop aims to build **one slice** after slice 0 — choose a thin slice if you want to test the riskiest assumption early. Build a second slice only if the first slice is complete.

> **Prerequisites**: Complete discovery before the workshop using the [discovery guide](../../../discovery/README.md). You need:
> - `discovery/scenarios/scenario.md` — scenario overview and problem statement
> - `discovery/personas/persona-report.md` — researched NHS personas
> - `discovery/user_journeys/data/journey-*.md` — detailed user journeys with Mermaid diagrams
> - `discovery/open-questions.md` — open questions, with a direction for each question that blocks the first slice
> - `discovery/interface-register.md` — external systems, with a draft alpha approach (real, sandbox, mock or not used)
> - `discovery/discovery-notes.md`, reviewed by the team, with an `Agreed` "Steer" section: the priority journey, the riskiest assumption and a first slice candidate
>
> See the [discovery guide](../../../discovery/README.md) for how to produce these artefacts.

## Setup (30 minutes)

1. Open your repo in GitHub Codespaces or VS Code with the provided Dev Container (all prerequisites are pre-installed)
2. Verify your discovery artefacts are in `discovery/` (`scenarios/`, `personas/`, `user_journeys/`), and that the discovery pull request is merged to `main`
3. Sign in to GitHub: `gh auth login`, then check with `gh auth status`. Phase 3 creates GitHub issues, and each slice opens a pull request
4. Log in to Azure: `az login`
5. Set your Azure subscription: `az account set --subscription <id>`

### Branches and pull requests

The agents create the branches and pull requests. See [Branches and pull requests](../README.md#branches-and-pull-requests). Ask the agent at the start of Phase 1: "Create the `design` branch."

---|---|---|
| Discovery (before the workshop) | `discovery` | One pull request. Stakeholders review it at sign-off. Merge it before Day 1 |
| Phases 1 to 4: high-level design, ADRs, stories and backlog | `design` | One pull request. Merge it before slice 0 |
| Slice 0a and 0b | `slice-0-scaffold`, `slice-0-deploy` | One pull request each |
| Each slice | `slice-N-short-name` | One pull request for each slice |
| Fixes after visual QA | `slice-N-fixes` | One pull request |

Start each branch from an up-to-date `main`. Ask the agent at the start of Phase 1: "Create the `design` branch."

---

## Phase 1 — Architecture Design (1 hour)

Before writing any code, design the technical architecture informed by your discovery artefacts. This phase uses the **NHS Architect** agent, which will ask you questions and present options interactively.

### Start the Architecture Session

**Agent**: NHS Architect

**Skills**: `nhs-architecture-design`, followed by `nhs-adr-writer` when creating ADRs.

> Read the discovery artefacts in `discovery/scenarios/`, `discovery/personas/`, and `discovery/user_journeys/data/`. Design the architecture for this service.

**What this creates**:

- `docs/architecture/high-level-design.md` — the high-level design (HLD): the overall design, a Components table of Azure resources, and a Decisions table that links to each ADR. It is a living document. The team reviews it. It is not a decision
- `docs/adr/001-dependency-strategy.md` — ADR-001: what is real, sandbox or mock
- `docs/adr/002-…`, `003-…` — one ADR for each decision point, for example hosting, data store and authentication
- `docs/adr/README.md` — the ADR index
- `docs/architecture/architecture.drawio` and `.png` — the architecture diagram, with the Azure icons

The agent will:

1. **Review the default tech stack** and ask if you want to change anything (e.g. add a database, change the frontend framework, add authentication)
2. **Update `tech-stack.instructions.md`** if you make any changes — this ensures all other agents use the correct stack
3. **Analyse your discovery artefacts** and confirm understanding, including any existing work in `discovery/inputs/`
4. **Present architecture decision points** with 2–3 options each, all together — you choose, and the agent records who chose
5. **Compare candidate architectures** when decisions depend on each other — 2 or 3 options, each with a diagram and a comparison table — you choose
6. **Map user journeys to API endpoints, data models, and frontend pages**
7. **Prioritise journeys** — from your steer (priority journey and riskiest assumption) and the technical dependencies
8. **Write the high-level design** at `docs/architecture/high-level-design.md`
9. **Write the dependency strategy** as ADR-001 at `docs/adr/001-dependency-strategy.md` — for each dependency, whether the alpha uses the real system, an NHS sandbox or an external mock service
10. **Write one ADR for each other decision point**, and check that each decision in the high-level design has an ADR
11. **Generate a draw.io architecture diagram** with the official Azure icons at `docs/architecture/architecture.drawio`, export it to `docs/architecture/architecture.png` with `scripts/export-diagrams.sh docs/architecture`, and check the PNG

> **Diagrams are living artefacts.** The architecture diagram you generate here is a first draft, not a one-off deliverable. You will revisit it after the ADR review (Phase 4), as you build (Phase 6), and again on Day 2. Export each diagram to PNG with `scripts/export-diagrams.sh docs/architecture` after each change so it always reflects the current design. You can also ask the **NHS Architect** agent for additional diagrams when they would help the team — for example a data model (entity-relationship) diagram, a sequence/data-flow diagram for a key journey, or a deployment diagram. Keep them alongside the architecture diagram in `docs/architecture/`.

### Review the Architecture (15 minutes)

Walk through as a team:
- **Scenario & problem statement** — is the scope clear?
- **Personas** — who are the primary users?
- **User journeys** — which journeys will you build? Are they prioritised by riskiest assumption? (see [focus on testing your riskiest assumptions](https://www.gov.uk/service-manual/agile-delivery/how-the-alpha-phase-works#focus-on-testing-your-riskiest-assumptions))
- **High-level design** — does the architecture make sense given the constraints? Does the Components table match the diagram?
- **ADRs** — does each decision have its own ADR? A named person accepts each ADR
- **Dependency strategy** — are you clear what is real and what is mocked? Is each mock a national system that you cannot reach in the alpha?
- **Diagram** — open `docs/architecture/architecture.drawio` in VS Code (draw.io extension) or `docs/architecture/architecture.png` to review visually. Is anything missing that a further diagram would make clearer (e.g. data model or a key journey's data flow)?

Review the high-level design before moving to user stories. A named person reviews it. Expect the diagram(s) to change as the design firms up — that is the point.

---

## Phase 2 — Generate User Stories (30 minutes)

Before building, decompose the user journeys into implementable user stories with acceptance criteria. This phase uses the **NHS Product Owner** agent.

**Agent**: NHS Product Owner

**Skills**: `nhs-product-backlog` and `nhs-user-stories`.

> Read the discovery artefacts in `discovery/scenarios/`, `discovery/personas/`, and `discovery/user_journeys/data/`, the high-level design in `docs/architecture/high-level-design.md` and the ADRs in `docs/adr/`. Decompose all user journeys into user stories with acceptance criteria.

**What this creates**: one file for each story in `user_stories/story-NNN-short-slug.md`, and a list of decisions that have no ADR yet.

The agent will:

1. **Read all discovery artefacts, the high-level design and the ADRs** — understands the journeys, personas, and technical design
2. **Decompose each journey into discrete user stories** — typically 3–8 stories per journey
3. **Write acceptance criteria** in four categories: Functional (Given/When/Then), Accessibility, Clinical Safety, Data Protection
4. **Present stories for review** — you approve, adjust, or add stories before they are saved
5. **Save each story** as a separate file in `user_stories/story-NNN-short-slug.md`, with the first fields of its **Build context** section (depends on, answered questions, out of scope)
6. **Check that each decision has an ADR** — list each decision that a story relies on but that has no ADR. The NHS Architect writes these ADRs in Phase 4

### Review the Stories (10 minutes)

Walk through as a team:
- Are any stories missing from the journeys?
- Should any be split further or merged?
- Are the acceptance criteria testable?
- Which decisions have no ADR yet?

Approve the stories before moving to slices.

---

## Phase 3 — Recommend Slices (20 minutes)

Turn the flat list of stories into an ordered list of slices. This phase uses the **NHS Product Owner** agent.

**Agent**: NHS Product Owner

**Skill**: `nhs-product-backlog`.

> Recommend slices from the user stories in `user_stories/`, with their dependencies. Save the backlog to `user_stories/backlog.md`, then create one GitHub issue for each slice.

A **slice** is a set of stories that you build, review and show together. You choose the type of each slice:

- **Thin slice** — the shortest end-to-end path that proves one assumption. It can be part of a journey.
- **Journey slice** — one complete journey, including its failure paths.

In a 2-day workshop, aim to build 1 slice after slice 0. A thin slice tests the riskiest assumption sooner.

**What this creates**: `user_stories/backlog.md` with the slices, their order and their dependencies, and one GitHub issue for each slice. The agent checks `gh auth status` first.

The agent will:

1. **Ask which slice type you want** for the first slice, with a recommendation
2. **Recommend slices** — each with the assumption it tests, its stories, the slices it depends on, its external dependencies (real, sandbox or mock), and whether it can run in parallel with another slice
3. **Order the slices** — your steer and the riskiest assumption first, then the dependencies
4. **Save the backlog** to `user_stories/backlog.md`, with a dependency diagram. Slice 0 is the walking skeleton: scaffold, CI and deployment
5. **Create one GitHub issue for each slice** after you confirm the list. The issue links to the story files. The stories stay in Markdown

### Review the Slices (10 minutes)

Walk through as a team:

- Does the first slice test the riskiest assumption?
- Can each slice be shown end to end on the deployed service?
- Are the dependencies in the right order? Are the slices marked as parallel truly independent?

Approve the backlog before moving to ADR review.

---

## Phase 4 — Architecture ADR Review (30 minutes)

Now that user stories exist, run the **NHS Architect** agent a second time. The stories reveal detailed technical decisions (data models, integrations, error handling, auth flows) that were not visible during the initial architecture phase. This pass identifies the ADRs needed and creates them. Expect several new ADRs — one for each new decision.

**What this creates**: new ADRs in `docs/adr/` (one decision in each), an updated ADR index, an updated Decisions table and diagram in `docs/architecture/`, and the completed build context in each story.

### Start the ADR Review Session

**Agent**: NHS Architect

**Skills**: `nhs-architecture-design` and `nhs-adr-writer`.

> Read the user stories in `user_stories/`, the backlog in `user_stories/backlog.md`, the high-level design in `docs/architecture/high-level-design.md`, the ADRs in `docs/adr/`, and the discovery artefacts. Identify each decision that needs an ADR, including the decisions without an ADR in the backlog. Then write one ADR for each decision.

The agent will:

1. **Review user stories alongside the architecture** — identify decisions implied by the stories (e.g. data storage for specific entities, auth strategy for role-based access, API versioning, error handling patterns)
2. **Identify required ADRs** — present a list of ADR topics with rationale and confirm with the team
3. **Create the ADRs** — write one ADR for each decision to `docs/adr/` following the MADR format from the `nhs-adr-writer` skill
4. **Update the ADR index and the high-level design** — update `docs/adr/README.md`, and add a row for each new ADR to the Decisions table in `docs/architecture/high-level-design.md`. Report any decision that still has no ADR
5. **Update the architecture diagram** — revise `docs/architecture/architecture.drawio` so it reflects the decisions captured in the new ADRs, and add any further diagrams that now help (e.g. a data model diagram for the chosen storage, or a sequence/data-flow diagram for an auth or integration flow). Export them all to PNG with `scripts/export-diagrams.sh docs/architecture`
6. **Check the slice order** against the ADRs and the dependency strategy
7. **Complete the build context in each story** — ADRs, API contract, data model, pages and components, files to change, external dependencies, synthetic data and validation commands. A story with an open blocking question is marked `Not ready`

> **Why the build context matters**: a complete build context answers the questions an engineer would ask. Then the build agent does not need to reason about design decisions, so it is faster, uses fewer tokens, and can run on a lower-cost model.

### Review the ADRs (10 minutes)

Walk through as a team:
- Does each decision in the Decisions table of the high-level design have its own ADR?
- Do the ADRs cover all significant decisions from the stories?
- Are any decisions missing (database choice, auth strategy, external integrations)?
- Are the alternatives and trade-offs realistic?
- Does the architecture diagram still match the design after the new ADRs? Would another diagram make a key flow clearer?
- Is each story in the first slice `Ready`? If not, get a direction for the blocking question now.

Accept the ADRs before moving to scaffold. Then ask the agent to open the `design` pull request, and merge it.

---

## Phase 5 — Slice 0: Scaffold, CI and Deploy (1.5 hours)

Slice 0 is the walking skeleton. It has two pull requests. CI comes first, so that every later pull request is checked. **Nothing is deployed until the security gate passes** (see the `azure-nhs-deploy` skill).

### Slice 0a — Scaffold and CI

**Agent**: NHS Service Builder

**Skills**: `fastapi-react-azure`, `automated-testing`, `playwright-nhs-e2e`, and `github-actions-pipeline` (CI mode).

> Build slice 0a: scaffold the service from `docs/architecture/high-level-design.md`, `docs/adr/001-dependency-strategy.md` and the ADRs in `docs/adr/`. Create the backend with a health endpoint, the frontend with NHS Design System components and a start page, the local data store containers, the Terraform for the architecture in the high-level design (validate and plan only), and the CI pipeline. Open a pull request.

**What this creates**: the `slice-0-scaffold` branch, `app/`, `frontend/`, `tests/`, the local container set-up, `infra/`, `.github/workflows/ci.yml`, `.github/dependabot.yml`, and one pull request.

The agent will:

- Create the backend app structure with middleware, and the frontend with NHS Design System components
- Add the local data store containers from the dependency strategy
- Write the Terraform for the architecture in the high-level design — each component, and any external mock services — and run `terraform validate` and `terraform plan`
- Check that the plan matches the architecture, and put the result in the pull request description
- Create `.github/workflows/ci.yml` and `.github/dependabot.yml`, and validate the CI workflow locally with `act`
- Open a pull request and stop

Then ask the **NHS Quality Engineer** to run these on the pull request:

> Review mode: review slice 0a, pull request #[number], with 2 engineers. Then run the reviews for the security gate in the `azure-nhs-deploy` skill.

Give the Critical and High findings to the NHS Service Builder to fix. Merge after CI passes and no Critical or High finding is open.

### Slice 0b — Azure Deployment

**Agent**: NHS Service Builder

**Skills**: `azure-nhs-deploy` and `github-actions-pipeline` (deploy mode).

> Build slice 0b: check the security gate, apply the Terraform, set up OIDC for GitHub Actions, and create the deploy pipeline. Open a pull request.

**What this creates**: the Azure resources, the `slice-0-deploy` branch, `.github/workflows/deploy.yml`, `docs/runbook.md`, and one pull request.

The agent will:

- Check the security gate. If it is not met, it stops
- Review the Terraform plan with you, then apply it after your `az login`
- Set up an OIDC federated credential and a GitHub environment. If you cannot create these, it stops and asks. With your agreement, it deploys from VS Code until OIDC is available
- Create `.github/workflows/deploy.yml`, which deploys on each merge to `main`
- Add "What is mocked in this alpha" to `docs/runbook.md`
- Open a pull request. After you merge it, verify that the health endpoint returns 200 on the live URL

---

## Phase 6 — Build Slices (3.5+ hours)

This is the core of Day 1. Build the slices in the order in `user_stories/backlog.md`, one GitHub issue and one pull request for each slice. Each slice can be shown end to end on the deployed service. In a 2-day workshop, aim to complete one slice. Start another slice only when the first slice is complete.

### Build → Review → Merge → QA → Demo → Repeat

For each slice:

1. **Build** — use the **NHS Service Builder** agent to build the stories in the slice. The agent reads the **Build context** in each story, builds API endpoints, frontend pages, tests and E2E tests, commits each verified story, and opens a pull request that links the slice issue. It is the only agent that writes to the checkout during the build.

   **Agent**: NHS Service Builder

   **Skills**: `fastapi-react-azure`, `automated-testing`, `playwright-nhs-e2e`, as needed.

   > Build slice [N] from its GitHub issue #[number]. Follow the Build context in each story. Open a pull request when CI passes locally.

   **What this creates**: the `slice-N-short-name` branch, one commit for each story, the code and tests for the stories, and one pull request that links the slice issue. The agent does the git work.

   Because each story has its build context, you can run the build on a lower-cost model. Use a high-tier model for the review.

2. **Engineering review** — after the Service Builder reports the pull request and the validation results, ask the **NHS Quality Engineer** to run the `engineering-review` skill in Review mode. You give the slice and the pull request number. The Quality Engineer finds the commits. Two read-only engineers on different models review the same commits independently. The Quality Engineer combines their findings and gives a verdict: MERGE or FIX-THEN-MERGE. Give any Critical or High findings to the NHS Service Builder to fix before you merge.

   **Agent**: NHS Quality Engineer

   **Skill**: `engineering-review`.

   > Review mode: review slice [N], pull request #[number], against the acceptance criteria of its stories, the ADRs and the repository rules. Use [model A] and [model B] for the engineers.

   If you leave out the models, the Quality Engineer asks you for them before it starts. Choose models from different providers. Run the Quality Engineer on a high-tier model.

   Do not let the Service Builder change the reviewed checkout while the review runs. If work must continue at the same time, create a separate checkout or detached worktree at the reviewed commits and run the review there.

   If the Service Builder meets a hard design question during the build, such as conflicting acceptance criteria or a security or clinical-safety trade-off, it stops and runs Decide mode itself with three engineers. It shows you the recommendation and continues after you agree. During architecture work, ask the **NHS Architect** to run Decide mode.

3. **Merge and deploy** — merge the pull request after CI passes and the review findings are fixed. The deploy pipeline deploys the slice. If the slice changes Terraform, apply it only after the security gate in the `azure-nhs-deploy` skill passes.

4. **Visual QA** — use the **NHS Quality Engineer** with the `visual-qa` skill to review each page in the slice.

   Capture each page at desktop and mobile sizes. Walk through the slice's path. Check that the rendered content matches the API data. Run the review in VS Code. Start the app locally first, then check the deployed URL.

   **Agent**: NHS Quality Engineer

   **Skill**: `visual-qa`.

   > Review the pages and the path that slice [N] delivers (stories [story-001, story-002]). Check layouts, NHS Design System components, form validation, navigation, and data correctness at both desktop and mobile viewports.

5. **Fix** — the NHS Quality Engineer fixes issues found in layout, data, and navigation, in a new pull request. Let it iterate until clean.

6. **Demo** — walk through the slice end-to-end on the deployed service to confirm it works and can be demonstrated.

7. **Readiness loop** — the hardening and evidence for the slice. On Day 2, run it for each slice built on Day 1. See the [Day 2 guide](day2-guide.md).

8. **Show and tell** — ask the **NHS Delivery Lead** to run `stakeholder-pack` with the type `show-and-tell` for the slice, then `marp-slides`. The pack is for stakeholders: it has no file paths, issue numbers or commit details.

9. **Complete the slice, or move its stories** — follow "Complete a Slice or Move Its Stories" (Step 6b of the `nhs-product-backlog` skill) with the **NHS Product Owner**. Do not mark the slice complete because time ran out.

10. **Repeat** — move to the next slice in the backlog, only when this slice is complete.

### Parallel Work

Build two slices at the same time only if `user_stories/backlog.md` marks them as parallel. Parallel work needs more memory and more review time, so in a 2-day workshop build one slice at a time unless the team has spare capacity.

For each parallel slice:

- Create a separate worktree: `git worktree add ../<repository>-slice-N slice-N-short-name`. Run one NHS Service Builder in each worktree.
- Use a separate database in the **shared** local data store container, as `docs/adr/001-dependency-strategy.md` says. Do not start one container for each worktree unless the ADR records that fallback. Many containers use too much memory.
- Use different local ports for each worktree.
- Open one pull request for each slice. Merge them one at a time, and rebase the other slice after each merge.

### While the Agents Work

- Watch for questions — the agents may need clarification on specific stories
- Review the code as it's created — catch design issues early
- If you spot problems, steer the agent in the chat
- Follow the build backlog — work through the slices in `user_stories/backlog.md` in order; each slice can be shown end to end once built
- If a story is `Not ready`, get a direction for its open question, then ask the NHS Architect to update the build context

### End of Day 1 — Wrap-up (5 minutes)

The slice is the unit of review. Each slice already had its engineering review, so there is no separate review at the end of the day.

1. If a slice is not complete, leave its pull request open. Do not merge part of a slice. On Day 2, finish it, or ask the **NHS Product Owner** to move its unfinished stories to a later slice
2. If building revealed architecture changes (new components, services, or data flows), ask the **NHS Architect** agent to update the high-level design and `docs/architecture/architecture.drawio` so they match what was actually built, and export the PNG with `scripts/export-diagrams.sh docs/architecture`
3. Note which slices are complete and merged — Day 2 runs the readiness loop for each one

---

## Tips

- **Arrive with discovery done** — the workshop is for building, not researching
- **Architecture first** — do not scaffold until the high-level design is reviewed and the ADRs are accepted
- **Build in slices** — build one slice at a time as a pull request, then review, merge, Visual QA and demo, then repeat. The slice is the unit of delivery and review
- **Complete means complete** — see "Complete a Slice or Move Its Stories" (Step 6b of the `nhs-product-backlog` skill)
- **Secure before you deploy** — do not apply Terraform until the security gate in the `azure-nhs-deploy` skill passes
- **Prioritise the riskiest assumption first** — build the backlog in priority order so the riskiest assumptions are tested earliest
- **Choose the slice type** — a thin slice proves one assumption sooner; a journey slice completes a whole journey
- **Use skills for procedures** — keep the role agent and select the skill that matches the task
- **Verify on the live URL** — always check the deployed service after deployment
- **Keep diagrams alive** — the architecture diagram is a living artefact; update it (and add new diagrams) whenever the design changes, and export the PNGs again
- **Context in the stories** — the more questions the build context answers, the less the build agent has to reason
- **Let the agents do the git work** — they create the branches, commit each story and open the pull requests. You give the pull request number for a review, not commit SHAs
- **Save discovery artefacts** — scenarios, personas, and journeys are evidence for GDS assessment on Day 2
