# AGENTS.md — AI assistant conventions (Safire vault)

**Read this file first** when editing or organizing this Obsidian vault. It applies to **any** AI agent or assistant (not one specific product). Tool-specific files (e.g. `CLAUDE.md`) may add extra notes but should not contradict this document.

## What this repository is

This is an **Obsidian markdown vault** for **Safire**. It is **not** a software project: there are no build systems, tests, or linting pipelines. Content is mostly `.md` files grouped by topic.

## Vault layout

At the vault root (this folder):

```
├── Daily Notes/        # Dated logs (typically YYYY-MM-DD.md)
├── Interviews/         # Candidate interview notes
├── New Hires/          # Onboarding docs
├── Planning/           # Project and facility planning
├── Research/           # Technical research (e.g. ESP32, PCB/schematics)
├── Reading/            # External reading notes
├── Safire Infrastructure Architecture/  # Network / infra notes
├── Silly/              # Informal notes
├── Tips/               # Quick reference cheatsheets
├── Tooling/            # Setup guides (drone, server, Pi, power)
├── Templates/          # Note templates
└── .obsidian/          # Obsidian app config and plugins
```

## `.obsidian/` and plugins

- **Do not** change files under `.obsidian/` unless the user explicitly asked for that change (settings, graph colors, plugin data, etc.).
- Installed plugins include **obsidian-git**, **obsidian-local-rest-api**, **obsidian-excalidraw-plugin** (see plugin docs for behavior).

## Content conventions

- **Internal links**: Obsidian `[[WikiLink]]` syntax — links are to note titles/paths in the vault, not necessarily filesystem paths.
- **Highlights**: `==highlighted text==` (Obsidian highlight).
- **Canvas** (`.canvas`) and **Excalidraw** (`.excalidraw`) files are structured JSON; **edit them in Obsidian**, not by hand in raw JSON unless the user requests it.

## Domain context (terms you may see)

- **Hardware**: ESP32-C6, Modal/VOXL drone (Blue UAS Framework 2.0), Raspberry Pi, AMD EPYC build server  
- **Networking**: WireGuard (e.g. VPN `51820`, Web UI `51821`), Ubiquiti Dream Pro Max, Nginx Proxy Manager (`80`/`443`, admin `81`)  
- **ML/DevOps**: ClearML (e.g. UI `8080`, API `8008`, fileserver `8081`)  
- **Drone shell**: often via **ADB** on Android-based Linux (`android-platform-tools` on macOS)  
- **Python**: `pyenv` + `pyenv-virtualenv` are common in notes  

## How agents should work here

- **Prefer** small, purposeful edits; don’t refactor or reorganize the vault without being asked.
- **Don’t** create new notes or folders unless the task calls for it (or the user asked for documentation of something).
- **Respect** person-specific or sensitive notes (interviews, people, planning): follow the user’s instructions and avoid unnecessary duplication or exposure across notes.
- If **automation or scripts** exist under `Tooling/`, read any comments or headers there before changing behavior.

## Related files

- **`CLAUDE.md`** — additional context for Claude Code; shared rules live here in `AGENTS.md`.
# Content conventions

## Note color conventions (Graph View)

Notes should be color-coordinated by their most prominent topic using Obsidian's **Graph View node color groups**. This helps visually distinguish project and domain clusters at a glance.

| Topic | Color | Scope |
|-------|-------|-------|
| **ARES** | Red | Notes related to the ARES contract (Air Force OTA) — battery development, ARES Case deliverables, off-grid military power systems |
| **BOLT** | Orange | Notes related to BOLT hardware — IoT telemetry node, drone power monitoring, LoRa/LoRaWAN, firmware |
| **Infrastructure** | Blue | Network, server, and DevOps notes — WireGuard, Ubiquiti, Nginx, ClearML, Raspberry Pi |
| **Planning** | Purple | Project planning, facility planning, roadmaps, and strategy notes |

**How to apply in Obsidian:** Graph View → Display → Groups → assign each color group a tag or path filter matching the relevant notes (e.g. tag `ares`, tag `bolt`, folder `Safire Infrastructure Architecture/`, folder `Planning/`).

**Agent guidance:** When creating or categorizing notes, tag them so they fall into the correct color group. Do not manually edit `.obsidian/` config files to set these colors unless the user explicitly requests it.
