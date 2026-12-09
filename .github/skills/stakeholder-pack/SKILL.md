---
name: stakeholder-pack
description: 'Use when you need a pack for stakeholders: the discovery playback and sign-off, a show and tell after a slice or sprint, or a milestone pack (end of workshop, end of alpha, before an assessment). Written in Simplified Technical English with no repository details. Triggers: playback, sign-off, show and tell, milestone, stakeholder pack, end of discovery, end of alpha, /stakeholder-pack. Writes docs/packs/YYYY-MM-DD-<type>.md and a team notes file.'
---

# Stakeholder Pack

Follow the pack types, the method, the rules and the output templates in [discovery/prompts/stakeholder-pack.md](../../../discovery/prompts/stakeholder-pack.md). Read that file first. Also read the `simplified-technical-english` skill.

The steps below add only the repository steps.

## What this skill creates

| File | Audience |
|---|---|
| `docs/packs/YYYY-MM-DD-<type>.md` | Stakeholders. No file paths, identifiers or commit details |
| `docs/packs/YYYY-MM-DD-<type>-notes.md` | The team only. The sources and the identifiers for each section |

`<type>` is `discovery-playback`, `show-and-tell` or `milestone`.

## Questions

Ask these questions together, with the ask questions tool if it is available. Otherwise, ask in the chat.

1. The pack type, if the user did not say.
1. The date and the audience.
1. For `show-and-tell`: the slice or the sprint.
1. For `milestone`: the name of the milestone.

## Inputs

Read the inputs for the pack type from the prompt file. Read only the files that exist. Also:

- For `discovery-playback`: if the persona slides are older than the persona report, tell the user to run the `persona-slides` skill again. If `discovery/discovery-notes.md` has rows with the status `Draft`, or the steer is not `Agreed`, list them as gaps that can stop sign-off.
- For `show-and-tell`: read the slice in `user_stories/backlog.md`, its GitHub issue with `gh issue view`, and the "Moved stories" table. If the slice is not `Complete`, say so in "What is not done yet". Do not describe the slice as complete.
- For `show-and-tell` and `milestone`: read the last pack in `docs/packs/`, and report only what changed since then.

## Output

1. Write the pack and the team notes file.
1. Give the gaps in the chat.
1. Tell the user to review the pack before they share it. The pack status stays `Draft` until a named person reviews it.

To make slides from the pack, use the `marp-slides` skill on the pack, not on the team notes.

## Validation

- Search the pack for `/`, `.md`, `#` followed by a number, and the identifier prefixes `DEC-`, `R-`, `Q-`, `UC-`, `IF-`, `HAZ-`, `ADR-`. Remove each one from the pack. Keep them in the team notes.
- Make sure that each identifier in the team notes is in the document that it comes from.
- Make sure that each path in the team notes goes to a file that exists.
- Make sure that the files have no real patient data.
- Check the pack with the `simplified-technical-english` skill in check mode.
