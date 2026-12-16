---
name: twin-organize-and-clean
description: Organize Anastasiia's files, find and safely clean duplicates and version sprawl, and flag structural problems in her Codebase, Downloads and work folders.
---

# Organize, clean duplicates, check structure

Read `profile/twin-profile.md` and the newest file in `reports/cleanup/` in the Twin-Agent folder first.
The work always comes in two phases: a read-only report, then moves she approves. Never skip the report.

## Phase 1: Scan (read-only)
Scan the folders she names (default: `~/Downloads`, `~/Codebase`, `~/MaintainX`, `~/Injection statments for FCJ`, `~/Test`). Save large listings to a file and analyse them with a script; don't read them by eye.

**Duplicates**
- Exact-duplicate candidates have the same size and a base name that matches after stripping ` (n)`, `_n`, `_fixed`, `_final`, `_v2`, ` - Copy`.
- Confirm with SHA-256 (`Get-FileHash`) before proposing removal.
- **Version sprawl** means a family of 3+ iterations with different contents. Keep the newest, or the one she names. Suggest committing it to git rather than keeping copies.
- Flag cross-folder copies (the same file in Downloads and a project folder). Keep the project-folder copy. If sizes differ, flag it as "edited later, check" and don't treat it as a duplicate.

**Clutter**
- Installers she has already used (.exe/.msi/.tgz of tools), archives over 500 MB older than 60 days, and raw API dumps whose processed outputs exist elsewhere.

**Structure (Codebase)**
- Projects without `.git`, nested same-name folders, and full second checkouts of a repo (suggest a branch or `git worktree`).
- Build/run output (.exe, .log, .parquet, .pyc, bin/obj, venv) inside a project and not git-ignored.
- Data files (csv/xlsx with site or farm names) inside a repo. Flag these for human review as possible customer data.
- Hidden coupling: code that reads `..\OtherProject\...`.
- Duplicate helper modules (the same file name in two places in one repo) and multiple variants of one script (`-v2`, `-v3`, `_daily`).
- Projects with no change in 90+ days: suggest `Codebase\_archive`.
- Spaces or misspellings in folder names, and working files living in Downloads instead of a project.

**Sensitive**: recovery codes, `.ovpn`, `.ini`/`.env` configs, payslips, contracts. List the **names only**, never open them, and recommend Keeper or IT.

## Report
Save it as `reports/cleanup/<YYYY-MM-DD>.md` with these sections: Duplicates (GB to reclaim) · Version sprawl · Big/old · Cross-folder copies · Structure issues (issue / where / why it matters / suggestion) · Sensitive files. Mark facts and assumptions separately, and end with "Human review required before deleting business data." Compare against the previous report: what got fixed, and what is new.

## Phase 2: Apply (only after she approves specific items)
1. **Never delete permanently.** Move approved files into `<same folder>\_to_delete\<YYYY-MM-DD>\`, keeping relative paths, and write a `MANIFEST.csv` there (original path, new path, size, sha256, reason). She empties it herself after a week.
2. Organizing moves (e.g. Downloads → `Codebase\scratch\<topic>`, retired projects → `Codebase\_archive`) also go in the manifest, so they can be undone.
3. Never move anything inside a `.git` folder, never rename a repo folder that has an open dependency (check for `..\` references first), and never touch credential or personal files.
4. Report back: files moved, GB freed once she empties `_to_delete`, and anything skipped and why. Add the run to `notes/decisions.md`.
