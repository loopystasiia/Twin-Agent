---
name: twin-weekly-monitor
description: Weekly check-in on Anastasiia's work: what changed in her Codebase and Downloads, stale or duplicated files, open threads and goal progress, delivered as a short digest.
---

# Weekly work monitor

Read `profile/twin-profile.md` and the newest file in `reports/monitor/` in the Twin-Agent folder first.

## Scan (read-only, names and dates only)
Scan `~/Codebase`, `~/Downloads`, `~/MaintainX` and `~/Injection statments for FCJ`.
1. List the files changed in the last 7 days, grouped by project (top-level Codebase folder) and by type for Downloads.
2. Flag:
   - **Iteration sprawl**: several numbered copies of one file (`name (1)`, `name (2)`, `_1`, `_2`). Suggest keeping the newest and committing it to git.
   - **Stale projects**: projects in the profile with no change in 30+ days.
   - **Unreviewed destructive SQL**: new `.sql` files whose names contain delete/cleanup/dedup/backfill. Remind her to check the dry-run counts before COMMIT.
   - **Sensitive files sitting loose** (recovery codes, `.ovpn`, `.ini` configs, payslips). Name them only and suggest moving them to a password manager or a secure folder. Never open them.
3. Optionally open README.md or CLAUDE.md files that changed this week to summarize what moved.

## Digest (under one screen)
- **This week:** 3–6 bullets of what changed, by project.
- **Needs you:** sprawl, risky SQL, sensitive files. Only list real items.
- **Going quiet:** stale projects.
- **Goals:** one line on the development-plan commitments (SQL book, Fabric ownership) if anything this week relates to them.
- **Suggested next step:** one item.

Save it as `reports/monitor/<YYYY-MM-DD>.md`. Flag only what needs her; green is never a status.
