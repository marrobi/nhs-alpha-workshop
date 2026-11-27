---
name: simplified-technical-english
description: 'Use when you write, rewrite or check text for stakeholders in ASD-STE100 Simplified Technical English (STE): stakeholder packs, status reports, the Summary sections of the high-level design and ADRs, DPIA and hazard log summaries, and GDS evidence. Triggers: simplified technical english, STE, ASD-STE100, plain English, rewrite for stakeholders, /simplified-technical-english.'
---

# Simplified Technical English

Use this skill to write or rewrite text in Simplified Technical English (STE). STE is a controlled language, based on [ASD-STE100](https://www.asd-ste100.org/). It makes technical text clear for all readers, including readers who do not have English as a first language and readers who are not technical.

The rules are in [`.github/instructions/plain-english.instructions.md`](../../instructions/plain-english.instructions.md). That file is the single source of the rules. Do not copy the rules into other files. This skill tells you when and how to apply them.

The ASD-STE100 specification is copyrighted. Do not copy text or the dictionary from the specification. Use the rules in the instructions file.

## Where to use STE

| Document | Audience | Which part |
|---|---|---|
| Stakeholder packs in `docs/packs/` (the `stakeholder-pack` skill) | Stakeholders, senior leaders, assessors | All of it |
| Weekly status reports in `discovery/status/` | Stakeholders | All of it |
| Discovery documents in `discovery/` | The team and stakeholders | All of it |
| `docs/architecture/high-level-design.md` | Stakeholders and engineers | The "Summary" section for stakeholders. The other sections for engineers, with the same rules |
| ADRs in `docs/adr/` | Assessors and engineers | The "Summary" section for stakeholders. The other sections for engineers, with the same rules |
| `docs/dpia/dpia.md` | The data protection officer (DPO), the information governance (IG) lead | The summary and the risk descriptions |
| `docs/clinical-safety/` | The Clinical Safety Officer | The summary and the hazard descriptions |
| `docs/gds-assessment.md` | GDS assessors | All of it |
| `docs/accessibility-statement.md` | The public | All of it. Also follow the NHS content style guide |

User-facing pages in the service follow the [NHS content style guide](https://service-manual.nhs.uk/content). Use the NHS Content Designer agent for them. STE does not replace the NHS content style guide.

## Write for stakeholders

Stakeholders do not use the repository. When you write for stakeholders:

1. Do not write file paths, branch names, commit SHAs, pull request numbers or command names.
1. Do not write identifiers such as `DEC-`, `R-`, `Q-`, `UC-` or `ADR-NNN` in the main text. Write what the item says. Put the identifiers in a separate notes file for the team, if the team needs them.
1. Write the full term for each acronym the first time.
1. Say what each technical item does for the user or the service. Example: change "Private endpoints on the database" to "The database is not open to the internet. Only the service can connect to it."
1. Say who did each action. Do not write "it was agreed". Write "The product owner agreed".
1. Follow "Never claim a check that no person made" in `.github/copilot-instructions.md`.

## Method

### Write mode

1. Read the rules in `.github/instructions/plain-english.instructions.md`.
1. Find the audience from the table above.
1. Write the text. Put the most important information first.
1. Do the checks in "Check mode".

### Rewrite or check mode

1. Read the text.
1. Check each rule in `.github/instructions/plain-english.instructions.md`:
   - sentence length: instructions 20 words or fewer, descriptions 25 words or fewer
   - active voice, simple verb tenses, one instruction in each sentence
   - the same term for the same thing each time
   - the simple word from the "Use this, not that" table
   - no words from "Words to avoid"
   - the full term for each acronym the first time
1. For stakeholder text, also check the rules in "Write for stakeholders".
1. Fix each problem. Do not change the meaning. Do not change code, commands, file names, quotes or the names of standards and products.
1. Tell the user how many problems you found and fixed, by rule. If a change can change the meaning, show the old and the new text and ask the user.
