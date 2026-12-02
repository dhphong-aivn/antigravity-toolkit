# Antigravity Toolkit (`v2` — Clean Architecture)

Personal, modular Antigravity customization repository designed for clean multi-machine syncing **without duplicating Marketplace plugins or `skills.sh` packages**.

## Architecture (Source + Manifest)

| Layer | Location | What Goes Here |
|---|---|---|
| **Custom Global Skills** | `skills/` | Only personal or curated GitHub skills **not** already provided by `ag-kit` (`code-review`, `find-skills`, `harness-creator`, `skill-creator`). |
| **`skills.sh` Manifest** | `manifests/skills-sh.txt` | Package names installed directly via `npx skills add` on each machine. |
| **Marketplace Checklist** | `manifests/marketplace-plugins.md` | Plugins installed directly from Antigravity Plugins Manager (`ag-kit`, `cloudflare`, `gdrive`, `gsheets`, etc.) so they auto-update cleanly. |
| **Sync Script** | `scripts/setup.ps1` | One-command Windows setup for new machines. |

## Setup on a New Machine (Windows PowerShell)

```powershell
git clone https://github.com/dhphong-aivn/antigravity-toolkit.git
cd antigravity-toolkit
powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1
```

Then open **Antigravity → Plugins Manager** and enable the plugins listed in `manifests/marketplace-plugins.md`.

## Rules

- Never commit `~/.gemini/config/plugins/` (Marketplace plugins or `ag-kit` copies) into `skills/`.
- Never commit `.env`, API keys, auth tokens, `projects/`, or `sidecars/`.
- Keep project-specific rules/skills inside each project's own `.agents/` directory.
