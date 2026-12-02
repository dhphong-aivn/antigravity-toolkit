# Antigravity Toolkit (`v2` — Clean Architecture)

Personal, modular Antigravity customization repository designed for clean multi-machine syncing **without duplicating official Marketplace plugins or `skills.sh` packages**.

## Architecture (Source + Manifest)

| Layer | Location | What Goes Here |
|---|---|---|
| **Custom Plugins** | `plugins/ag-kit/` | Community/custom Antigravity plugins not on the official Marketplace (`ag-kit` with `plugin.json`, agents, rules, and 40+ skills). Installed to `~/.gemini/config/plugins/` by `setup.ps1`. |
| **Custom Global Skills** | `skills/` | Personal or curated GitHub skills **not** already in `ag-kit` (`code-review`, `find-skills`, `harness-creator`, `skill-creator`). Installed to `~/.gemini/config/skills/` by `setup.ps1`. |
| **`skills.sh` Manifest** | `manifests/skills-sh.txt` | Package names installed directly via `npx skills add` on each machine. |
| **Marketplace Checklist** | `manifests/marketplace-plugins.md` | Official Marketplace plugins (`cloudflare`, `firebase`, `gdrive`, `gsheets`, `chrome-devtools-plugin`, `google-antigravity-sdk`) enabled via Plugins Manager. |
| **Sync Script** | `scripts/setup.ps1` | One-command Windows setup for new machines. |

## Setup on a New Machine (Windows PowerShell)

```powershell
git clone https://github.com/dhphong-aivn/antigravity-toolkit.git
cd antigravity-toolkit
powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1
```

Then open **Antigravity → Plugins Manager** and enable the official Marketplace plugins listed in `manifests/marketplace-plugins.md`.

## Rules

- Never commit official Marketplace plugins (`cloudflare`, `gdrive`, `gsheets`, etc.) — install them via Plugins Manager.
- Never duplicate `ag-kit` skills inside `skills/` (they live cleanly in `plugins/ag-kit/`).
- Never commit `.env`, API keys, auth tokens, `projects/`, or `sidecars/`.
- Keep project-specific rules/skills inside each project's own `.agents/` directory.
