# 2-day workshop playbook

Use this playbook when a team builds an alpha in a 2-day workshop. The team does a short discovery before the workshop. The [phases page](../README.md) gives the method for each phase.

## Schedule

| When | Phases | Tool | Guide |
|---|---|---|---|
| Before the workshop | Discovery | GitHub Copilot or Microsoft 365 Copilot | [Discovery guide](../../../discovery/README.md) |
| Day 1 | Design, slice 0 and one slice. The slice is the unit of delivery | Copilot agent mode in VS Code | [Day 1 guide](day1-guide.md) |
| Day 2 | Foundation issues, the readiness loop for each slice, then assess | Copilot coding agent on GitHub, and VS Code for local activities | [Day 2 guide](day2-guide.md) |

## Prerequisites

- A GitHub account with a Copilot seat.
- An Azure subscription with Contributor access to UK South.
- Access to [Microsoft 365 Copilot](https://m365.cloud.microsoft/chat/) with the Researcher agent, for discovery.

Use this template to make a new repository for your team. Open it in GitHub Codespaces or in VS Code with the Dev Container. The Dev Container has all other tools.

## Before the workshop

1. Run the `start-project` skill. Choose the `workshop-2-day` mode. This mode is the default.
1. Sign in to GitHub with `gh auth login`. The agents create branches, pull requests and issues.
1. If the team already has documents, research, designs or code, put them in `discovery/inputs/`. Ask the NHS Discovery Analyst to map them to the discovery documents. See [discovery/inputs/README.md](../../../discovery/inputs/README.md).
1. Complete the discovery steps in the [discovery guide](../../../discovery/README.md).
1. Collate the open questions with the `decision` skill in collate mode. Get a direction for each question that blocks the first slice.
1. Agree the priority journey, the riskiest assumption and a first slice candidate. Hold a short alignment session with the people who decide. The team reviews the "Steer" section of `discovery/discovery-notes.md`, which the NHS Discovery Analyst drafts, and the product owner agrees it.
1. List the external systems in `discovery/interface-register.md`, with a draft alpha approach for each: real, sandbox, mock or not used.
1. Open one pull request for discovery from the `discovery` branch. Optional: build the discovery playback pack for stakeholders with the `stakeholder-pack` skill. Merge the discovery pull request to `main` before Day 1.
1. Check which models your organisation's Copilot policy allows. See [Models](../../README.md#models).
