# Claude Code Obsidian Skills

A reference for available Claude Code skills that integrate with Obsidian vaults, sourced from GitHub.

---

## kepano/obsidian-skills

**Repo:** https://github.com/kepano/obsidian-skills
**Install:** `npx skills add` or copy to `~/.claude/skills/`

Five skills following the Agent Skills spec, compatible with Claude Code, Codex CLI, and OpenCode.

| Skill | What it does |
|-------|-------------|
| `obsidian-markdown` | Create/edit Obsidian Flavored Markdown — wikilinks, embeds, callouts, properties |
| `obsidian-bases` | Work with Obsidian Bases files — views, filters, formulas, summaries |
| `json-canvas` | Create/edit `.canvas` files — nodes, edges, groups, connections |
| `obsidian-cli` | Interact with vault via CLI; supports plugin and theme development |
| `defuddle` | Extract clean markdown from web pages (strips noise, saves tokens) |

---

## pablo-mano/Obsidian-CLI-skill

**Repo:** https://github.com/pablo-mano/Obsidian-CLI-skill
**Install:** `/plugin install obsidian-cli` in Claude Code marketplace
**Requires:** Obsidian Desktop v1.12.0+ with CLI enabled and Obsidian running

130+ commands across 17 areas for full vault control via Obsidian's official CLI (IPC-based):

- Files, Daily Notes, Search, Properties, Tags, Tasks, Links, Bookmarks
- Templates, Plugins, Sync, Themes, Snippets, Commands, Bases
- History, Workspace, Diff, Developer tools, Vault operations

Example commands: `obsidian create`, `obsidian search`, `obsidian tasks`, `obsidian daily:append`

---

## axtonliu/axton-obsidian-visual-skills

**Repo:** https://github.com/axtonliu/axton-obsidian-visual-skills
**Install:** `/plugin marketplace add axtonliu/axton-obsidian-visual-skills` then `/plugin install obsidian-visual-skills`
**Requires:** Obsidian Excalidraw plugin for Excalidraw skill

Three visual diagram skills:

| Skill | What it does |
|-------|-------------|
| `excalidraw` | Generate hand-drawn style diagrams (flowcharts, mindmaps, timelines, etc.) in Obsidian, standard, or animated mode |
| `mermaid` | Generate Mermaid diagrams (process flows, comparisons, sequence, state) with built-in syntax error prevention |
| `canvas-creator` | Generate `.canvas` files in mindmap or freeform layout with smart node sizing and color-coded organization |

---

## gapmiss/obsidian-plugin-skill

**Repo:** https://github.com/gapmiss/obsidian-plugin-skill
**Install:** `npx skills add https://github.com/gapmiss/obsidian-plugin-skill --skill obsidian`

For **developing** Obsidian plugins, not vault workflows. Covers:

- All 27 ESLint rules from `eslint-plugin-obsidianmd` v0.1.9
- Memory management, type safety, UI/UX, accessibility (keyboard nav, ARIA, focus indicators)
- Interactive plugin metadata validator against Obsidian's submission bot rules
- Submission requirements for the community plugin directory

---

## ArtemXTech/personal-os-skills

**Repo:** https://github.com/ArtemXTech/personal-os-skills
**Install:** Claude Code plugin marketplace

Six PKM-focused skills integrating external tools with Obsidian:

| Skill | What it does |
|-------|-------------|
| `granola` | Sync meeting notes from Granola into Obsidian (local cache, no API needed) |
| `wispr-flow` | Process voice dictation data — analytics, search, export, dashboard |
| `tasknotes` | Manage Obsidian tasks via TaskNotes API |
| `notebooklm` | Import Google NotebookLM notebooks as interconnected knowledge graphs |
| `recall` | Retrieve previous session context via temporal/topic search and graph visualization |
| `sync-claude-sessions` | Export Claude Code conversations to Obsidian markdown with auto-sync hooks |

---

## Notes for This Vault

- The `obsidian-cli` skill (pablo-mano) is most relevant for daily operations — note creation, search, task queries, daily notes
- The visual skills (axtonliu) complement the existing Excalidraw plugin already installed in this vault
- `sync-claude-sessions` (ArtemXTech) could be useful for preserving Claude Code conversations as vault notes
- Plugin development skill (gapmiss) is only relevant if developing custom Obsidian plugins
