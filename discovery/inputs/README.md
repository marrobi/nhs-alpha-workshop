# Existing work

Put the work that your team already has in this folder before you start discovery. Agents read it, so you do not start from nothing.

## What to put here

- Documents: business cases, research reports, service blueprints, meeting notes, requirements and policies.
- Designs: prototypes, wireframes, screenshots and diagrams.
- Code: an existing service, a prototype or scripts. Copy the code into a subfolder, for example `discovery/inputs/code/<name>/`. For a large code base, do not copy it. Write a link to its repository in `links.md`.
- Links: write links to documents or repositories that you cannot copy in `links.md`, with one line for each link that says what it is.

Use Markdown, plain text, PDF, images or source code. Agents cannot read some formats, for example a PowerPoint file. Export them to PDF or Markdown first.

## Rules

- Never add real patient data, real NHS numbers or real names of patients.
- Never add secrets, passwords, connection strings, tenant IDs or internal IP addresses. Remove them from code before you copy it.
- Agents read the files in this folder. They do not change them.
- Do not put the kit outputs here. The outputs go in their usual places, for example `discovery/scenarios/scenario.md`.

## How agents use this folder

| Agent | What it does with the existing work |
|---|---|
| NHS Discovery Analyst | Reads all the files first. Puts each fact in the kit document where it belongs: the scenario, the personas, the journeys, the decision log, the RAID log, the interface register or the discovery notes. Marks each new item `Draft`, and writes the input file as its source |
| NHS Architect | Reads the code and the designs. Records what the alpha reuses, changes or replaces in the "Existing systems and code" section of `docs/architecture/high-level-design.md` |
| NHS Service Builder | Reuses existing code only when the high-level design or an ADR says so |

To start, ask the NHS Discovery Analyst: "Read the existing work in `discovery/inputs/` and map it to the discovery documents."
