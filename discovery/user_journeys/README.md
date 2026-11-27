# User Journeys

This directory contains user journey documentation and diagrams that illustrate key workflows and functionality in the system.

## Directory Structure

```
user_journeys/
├── data/                    # Journey documentation files (markdown with embedded diagrams)
│   └── journey-[name].md    # Each journey as a single markdown file
├── templates/               # Templates for documentation
│   └── journey-template.md  # Template with sections and Mermaid diagram examples
└── README.md               # This file
```

### About the Directories

- **`data/`** - Stores your journey documentation files. Each file is a complete journey with embedded Mermaid diagrams in markdown format. Files are named `journey-[short-name].md` (e.g., `journey-patient-registration.md`)
- **`templates/`** - Contains the journey template markdown file showing the structure and where diagrams go
- **Diagrams** - Mermaid diagrams are embedded directly in the markdown files using code blocks, so they render alongside the journey documentation

## How to Use

### Step 1: Generate Journey Suggestions

1. Gather your **Scenario Overview**, **Problem Statement**, and **Personas**
2. In GitHub Copilot Chat, run the `/user-journeys` skill. If you have only Microsoft 365 Copilot, paste [`../prompts/user-journeys.md`](../prompts/user-journeys.md) into Microsoft 365 Copilot Chat
3. Provide your scenario and personas
4. Copilot will suggest user journeys, including failure journeys

### Step 2: Select Journeys to Develop

Review the suggestions and identify which journeys best demonstrate your system's key functionality.

### Step 3: Generate Detailed Journeys

Ask Copilot to create detailed documentation for your selected journeys, including:
- Step-by-step interactions
- Decision points and variations
- Touchpoints and channels
- Mermaid diagrams

### Step 4: Save Journey Documentation

Save the generated journey documentation to the `data/` directory as a single markdown file that includes embedded diagrams.

Naming convention:
```
journey-[short-name].md
```

Example files:
- `journey-patient-registration.md`
- `journey-appointment-booking.md`
- `journey-clinical-assessment.md`

Each file contains:
- Journey narrative and tables
- Embedded Mermaid diagrams in markdown code blocks
- All relevant context in one place

## Journey Documentation Template

Each journey file should follow this structure:

```markdown
# Journey: [Title]

**Primary Actor:** [Persona name]\
**Use cases:** [UC- identifiers]\
**Duration:** [Estimated timeframe]\
**Preconditions:** [What must be true before journey starts]\
**Success Criteria:** [How we know the journey succeeded]

## Overview
[2-3 paragraphs describing the journey context and importance]

## Main Flow
[Step-by-step table with Actor, Action, System Response, Notes]

## Decision Points
[Variations and alternative paths]

## Failure Paths
[What goes wrong, what happens, who fixes it, possible clinical risk]

## Touchpoints
- Digital: [Apps, web interfaces, SMS, etc.]
- Physical: [In-person interactions, forms, etc.]
- People: [Staff/role interactions]

## Pain Points & Opportunities
[Key challenges and improvement areas]

## Related Personas
[Who else is involved in this journey]

## Related Journeys
[Other journeys that intersect with this one]

## Open Questions
[Question, owner, date]
```

## Viewing Journey Diagrams

Diagrams are embedded directly in the journey markdown files, so they render automatically when you open the file in VS Code.

### VS Code (Recommended)
VS Code 1.121 and later render Mermaid diagrams in the Markdown preview. You do not need an extension.

1. Open any journey file from `data/` directory
2. Click "Open Preview to the Side" (Ctrl+K V / Cmd+K V)
3. Mermaid diagrams render in the preview panel alongside the journey documentation

**If the diagrams do not render**, uninstall the **Markdown Preview Mermaid Support** extension (`bierner.markdown-mermaid`), then restart VS Code. That extension stops the Mermaid support in VS Code from working (see [microsoft/vscode#317870](https://github.com/microsoft/vscode/issues/317870)). The Dev Container does not install it, and `.vscode/extensions.json` marks it as unwanted. If you use an older version of VS Code, update it.

If a diagram still does not render, the Mermaid syntax can be wrong. Run the export command below. It shows the error.

### Exporting Diagrams

The Dev Container installs a pinned Mermaid CLI. To export every Mermaid diagram in a journey file to PNG, run this from the repository root:

```bash
mkdir -p discovery/user_journeys/generated
scripts/diagrams/node_modules/.bin/mmdc \
  --puppeteerConfigFile scripts/diagrams/puppeteer-config.json --backgroundColor white \
  --input discovery/user_journeys/data/journey-name.md \
  --output discovery/user_journeys/generated/journey-name.png
```

The command writes one file for each diagram: `journey-name-1.png`, `journey-name-2.png` and so on. For diagrams in `docs/`, use `scripts/export-diagrams.sh`. Do not paste diagrams into online tools.

## Example Journey Structure

A complete user journey typically includes:

1. **Context Setup** - Who, when, where, why
2. **Entry Point** - How the journey begins
3. **Main Activities** - Primary steps toward the goal
4. **Decision Gates** - Choice points and variations
5. **Supporting Activities** - Help desk, escalation, etc.
6. **Resolution** - How the journey ends successfully
7. **Exception Handling** - What happens when things go wrong

## Best Practices

- **One actor per journey** - Focus on a primary persona's perspective
- **Define scope clearly** - Start/end points are unambiguous
- **Include alternatives** - Happy path AND edge cases
- **Show interactions** - How multiple personas and systems interact
- **Be specific** - Name screens, forms, documents
- **Make it testable** - Success criteria should be measurable
- **Accessibility first** - Consider WCAG 2.1 AA requirements throughout

## Workflow Integration

These user journeys complement the personas and scenarios:

```
Scenario & Problem Statement
         ↓
      Personas
         ↓
    User Journeys ← You are here
         ↓
  Process Flows / Wireframes
         ↓
   Implementation & Testing
```

## Mermaid Diagram Types

When asking Copilot to generate diagrams for your journeys, request:
- **`sequenceDiagram`** - Show actor interactions over time (best for multi-actor workflows)
- **`flowchart`** - Show decision points and process flows (best for complex paths)
- **`timeline`** - Show journeys spanning days/weeks/months (best for long-duration journeys)
- **`graph`** - Show relationships between systems/actors (best for architecture)

Each diagram is embedded as a Mermaid code block in the markdown file:
```markdown
## Actor Interactions

` ` `mermaid
sequenceDiagram
    Patient->>System: Registers
    System->>GP: Sends referral
    GP->>System: Confirms receipt
` ` `
```

## File Examples

- `journey-registration.md` - Patient registration process
- `journey-appointment.md` - Booking and attending appointment
- `journey-referral.md` - Specialist referral workflow
- `journey-data-entry.md` - Clinical data entry process
