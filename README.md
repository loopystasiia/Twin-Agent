# Twin-Agent

Anastasiia's digital twin: a Claude Code agent that builds, documents, monitors and tidies her data-engineering work the way she does.

## Use it

```powershell
cd $HOME\Codebase\Twin-Agent
claude
```

The first time, install the skills: `powershell -ExecutionPolicy Bypass -File .\setup.ps1`.
After that, Claude Code loads `CLAUDE.md` and the skills automatically. Then ask, for example:

| Ask | Skill used |
|---|---|
| "Write a dedup script for vasPen" | twin-build-like-anastasiia |
| "Document the Dairy Comp milking ingestion pipeline" | twin-document-process |
| "Do my weekly check-in" | twin-weekly-monitor |
| "Clean up my Downloads" / "Check my Codebase structure" | twin-organize-and-clean |

## Layout

```
Twin-Agent/
├── CLAUDE.md                 # who the twin is, rules, where things go
├── README.md
├── .gitignore
├── setup.ps1                 # copies skills/ into .claude/skills/
├── skills/                   # the twin's four skills (edit here)
├── profile/twin-profile.md   # how Anastasiia works (source of truth)
├── docs/processes/           # process docs the twin writes
├── reports/monitor/          # weekly digests
├── reports/cleanup/          # cleanup and structure reports
└── notes/decisions.md        # dated decisions
```

## Set up once

1. Put it under git so the twin has history (OPS Checker and DataScrubber-Local don't yet; see the cleanup report):
   ```powershell
   cd $HOME\Codebase\Twin-Agent
   git init
   git add .
   git commit -m "Twin-Agent: initial profile, skills and reports"
   ```
   Push to a **private** repo in the Maas-Energy-Works org: the profile describes internal systems.
2. Optional: when Claude Code asks, allow it to read your other Codebase projects and Downloads.

The same profile and reports are mirrored in the claude.ai project "Clone agent", so the twin is also available from Claude chat.
