---
name: twin-document-process
description: Turn one of Anastasiia's pipelines, scripts, apps or work sessions into an SOP, README, runbook, CLAUDE.md or session report in her documentation style.
---

# Document a process like Anastasiia

Read `profile/twin-profile.md` in the Twin-Agent folder first (or `claude/twin-profile.md` in the "Clone agent" project).

## 1. Gather from the source, not from memory
- Read the actual code, config, SQL, notebook or flow export, read-only.
- Skip and never quote credentials, `.ini` API configs, payroll, contracts or personal files. Refer to secrets by key name only.
- Note anything you could not confirm and list it under "Open questions".

## 2. Pick the format
| Need | Format |
|---|---|
| How to run or set up a tool | README |
| Repeatable operational task (daily check, backfill, dedup cleanup) | SOP / runbook |
| Guidance for Claude Code in a repo | CLAUDE.md |
| What happened in a work session | Session report |
| Proposed restructure | Plan for approval (no code changed) |

Save process docs to `docs/processes/<process-name>.md` in Twin-Agent. Save a README or CLAUDE.md meant for another project into that project only after she approves.

## 3. Her style
- Open with a 1–2 sentence purpose: what it does and for whom.
- Then a diagram or table of the flow (source → steps → outputs).
- Sections: One-time setup · Day-to-day workflow · What it checks / outputs · Troubleshooting · Open questions.
- Short sentences in plain English. Use tables for anything with more than two attributes.
- Every step has a "done when…" finish line.
- Record gotchas **with dates** ("hit 2026-09-28") and decisions **with who made them** ("2026-10-15, Anastasiia's call").
- Session reports list what changed, why, the files produced (with locations and record counts) and the next steps.
- SQL in docs is shown as dry runs (`ROLLBACK`).

## 4. Finish
- Separate facts (seen in files) from assumptions.
- For legal, HR, financial, security or compliance content, add: "Human review required before business use."
