---
type: project
status: planning
domain: productivity-automation
project_area: meeting-transcription
stack:
  - whisper-cli
  - ffmpeg
  - obsidian
  - cursor
  - nginx
platforms:
  - ios
  - macos
tags:
  - project/active
  - automation
  - obsidian
  - speech-to-text
  - meetings
  - mobile-ingest
not_related_to:
  - EOS
  - Bolt
  - Storm
priority: medium
date: 2026-04-13
last_discussed: 2026-04-14
decisions_complete: true
collaboration_stage: implementation-ready
deployment: local-macos
iteration_scope: m4a-to-note-via-cursor-agent
---

# Meeting recording → Obsidian pipeline

Personal automation (**v1 runs locally on macOS**; **Docker deferred**): audio in a configured **inbox** → **ffmpeg** (**.m4a → WAV**) → **whisper-cli** (fixed **`en`**, plain transcript) → **Cursor agent** (fixed prompt: **summary + Obsidian note** + **`transcript_path`** wikilink) → **delete** **.m4a** and **.wav**; **retain** raw Whisper **`.txt`** in vault **`transcripts/`**. On failure, move artifacts to **`failed/`** + log. **Out of scope:** EOS, Bolt, Storm.

---

## Roadmap — *this iteration*

| In scope | Out of scope (later) |
|----------|----------------------|
| **.m4a** as primary ingest format | Microphone / browser / PWA capture |
| Watch folder → convert → transcribe | Long-term **audio archive** (v1 **deletes** audio after success) |
| **Cursor agent** + **pre-built prompt** → `Meetings/` note | Other LLM runners (unless agent step is swapped) |

---

## End-to-end pipeline (v1)

```mermaid
flowchart LR
  inbox[Watch inbox .m4a]
  wav[ffmpeg → WAV 16k mono PCM]
  txt[whisper-cli → plain text]
  agent[Cursor agent + prompt]
  note[Write Meetings/*.md]
  del[Delete .m4a + .wav]
  inbox --> wav --> txt --> agent --> note --> del
  txt -.->|persist| transcripts[transcripts/*.txt kept]
```

1. **Ingest:** New **`.m4a`** appears in the watched **inbox** folder (absolute path in **config** on the Mac).
2. **Normalize:** **ffmpeg** → **16 kHz, mono, PCM WAV** (Whisper-friendly).
3. **Transcribe:** **whisper-cli** — **fixed `en`** language + fixed model → **plain text** (e.g. `.txt` in scratch or `transcripts/`; host **Metal** build per [[Tooling/whisper-cpp Setup]]).
4. **Synthesize note:** Orchestrator hands **full transcript text** (path or stdin) to a **Cursor agent** run with a **versioned prompt template**. The agent produces a **single Markdown file** under **`Meetings/`** (flat folder; filename pattern **decision 5**):
   - **YAML frontmatter** — queryable properties (Dataview-friendly), including **`transcript_path`** (vault-relative wikilink to the **`.txt`**).
   - **Body** — concise **meeting summary** + optional sections (decisions, action items, open questions) as the prompt defines.
5. **Cleanup (success path only):** Delete the original **`.m4a`** and the **`.wav`**. **Keep** the Whisper **`.txt`** in a dedicated folder (v1 default: vault **`transcripts/`**, path **configurable** in the single config file). Meeting notes remain **summary-only**; full raw text lives only in those `.txt` files.

**Failure path:** Do **not** delete source/intermediate files on failure. Move the **`.m4a`** and any job artifacts (`.wav`, `.txt` if present) into **`failed/`** (e.g. `<inbox>/failed/`; create if needed) **and** log the error (**decision 7**).

**Re-process policy (unchanged):** If the same file shows up again, **run again** (no “already done” skip).

---

## Paths & scope (local v1)

**Execution:** **Docker deferred** — orchestrator, **ffmpeg**, and **whisper-cli** run **natively on macOS** (benefit: **Metal** `whisper-cli` from Homebrew). Revisit containerization later if you want a Linux deploy.

| Config key (conceptual) | Purpose |
|-------------------------|---------|
| **inbox** | Folder to **watch** for new **`.m4a`** files |
| **inbox/failed** | On failure, move job files here (subdir of inbox or sibling — **pick one in implementation** and document) |
| **vault `Meetings/`** | Absolute path to vault **`Meetings/`** — **only** meeting notes written here |
| **vault `transcripts/`** | Absolute path to **`transcripts/`** — **only** raw Whisper **`.txt`** written here |
| **work / scratch** | Temp **`.wav`** (and optional intermediate files) before cleanup |

**Vault write scope (decision 4, adapted for local):** Tooling must **only** create/change files under the configured **`Meetings/`** and **`transcripts/`** trees — **not** the rest of the vault. No bind mounts needed; this is **policy + config**.

**Wikilinks:** Meeting notes should use **vault-root-relative** links Obsidian understands (e.g. **`[[transcripts/foo.txt]]`**) matching real paths on disk.

**Rule:** One **config file** with **absolute paths** on the Mac: inbox (and failed policy), `Meetings/`, `transcripts/`, scratch, whisper model path, **prompt template**, Cursor invocation, logging path.

---

## Modular shape (stages)

| Stage | Job | Output |
|-------|-----|--------|
| **A — Ingest** | Watch inbox; filter **`.m4a`** (ignore other extensions unless you expand allowlist) | path per file |
| **B — Normalize** | **m4a → WAV** | 16 kHz mono PCM |
| **C — Transcribe** | whisper-cli | plain **transcript** |
| **D — Agent** | Cursor agent + **pre-built prompt** | Markdown with **frontmatter** + summary body |
| **E — Emit** | Write note under **`Meetings/`** | final `.md` path |
| **F — Cleanup** | After **E** succeeds | **Delete** `.m4a` and `.wav`; **keep** raw `.txt` in **`transcripts/`** (or config path) |

Stages **D/E** may be one agent action (“write this file in the vault”) or split (agent returns markdown; shell writes file) — pick one for simpler error handling.

---

## Cursor agent step (design)

**Inputs to the agent**

- **Transcript** (full text or path the agent is allowed to read).
- **Pre-built prompt** (checked in repo), e.g. instructions to:
  - Infer or state **title**, **date** (ISO), **participants**, **tags**, **topics**.
  - Emit **only** valid **YAML frontmatter** + Markdown body.
  - Follow vault **property naming** (snake_case) for Dataview.
  - **Not** invent facts not grounded in the transcript; mark uncertainty explicitly in prose if needed.

**Outputs**

- One **`Meetings/... .md`** file: **summary-only** for v1 — structured summary (+ optional sections per prompt). **No** full transcript in the **meeting note**; the **raw** Whisper output is still stored as **`.txt`** under **`transcripts/`** (not inlined in the note). Frontmatter **must** include **`transcript_path`** (wikilink or vault-relative path) to that **`.txt`** (**decision 9**).

**Automation surface (decided for v1)**

- **Fully automated:** orchestrator invokes **Cursor** (CLI / agent / documented headless path) so the **note is produced without manual IDE steps**. Standardize the exact command or API in implementation docs when built.

---

## Target properties on generated meeting notes (draft)

Adjust prompts to emit these consistently:

| Property | Role |
|----------|------|
| `type: meeting` | `WHERE type = "meeting"` |
| `date` (ISO) | Sort / filter |
| `meeting_title` | Display / search |
| `source_recording` | **Original `.m4a` basename** (audio deleted; pairs with transcript filename if useful) |
| `transcript_path` | **Required (v1)** — vault-relative wikilink to **`transcripts/...txt`** (e.g. `[[transcripts/foo.txt]]` or YAML-friendly path string + convention) |
| `transcription_model` | e.g. whisper model id |
| `language` | **`en`** (matches fixed whisper-cli language) unless you later add multi-language support |
| `participants` (list) | `contains(participants, "Name")` |
| `tags` / `topics` | Scoped queries |
| `cursor_prompt_version` | Which prompt template was used (reproducibility) |

Remove reliance on **`source_audio`** paths to real files unless you later reintroduce archive.

---

## Locked decisions (updated for v1 roadmap)

| Topic | Decision |
|-------|----------|
| Ingest | **Assignable** inbox folder — absolute path in **config** (local Mac) |
| Trigger | **Watch** |
| Primary format (v1) | **`.m4a`** in → ffmpeg → WAV |
| Normalize | **Mono 16 kHz PCM WAV** |
| Transcribe | **whisper-cli**, **plain text**, **fixed model**, language **fixed `en`** |
| Post-transcribe | **Cursor agent** with **pre-built prompt** → **summary + metadata** |
| Note location | Vault subtree **`Meetings/`** — **flat** (no `Meetings/2026/` subfolders) |
| Meeting note filename | **`YYYY-MM-DDTHH-mm-<slug>.md`** — date+time prefix for **same-day collisions**; **slug** from original `.m4a` stem and/or agent-derived title (sanitize for filesystem) |
| Note body (v1) | **Summary-only** — **no** full transcript in the **meeting note** (raw `.txt` in **`transcripts/`**) |
| Vault write scope | **Meetings + transcripts only** — same intent as old dual-mount rule: only those subtrees receive writes; **v1** enforced via **config paths** (local) |
| Execution | **Local macOS** — **Docker deferred**; use native **ffmpeg** + **whisper-cli** (Metal-capable) |
| On failure | Move **`.m4a`** + related **`.wav`/`.txt`** to **`failed/`** (under or beside inbox per implementation) + **log** |
| Meeting frontmatter | **`transcript_path`** (or equivalent wikilink field) **required** — link to raw **`.txt`** |
| Audio after success | **Delete `.m4a` and `.wav`** — **do not retain** |
| Whisper `.txt` after success | **Retain** in **`transcripts/`** (default; override via config) — audit/debug; **not** pasted into meeting note body |
| Mic / browser capture | **Skipped this iteration** |
| Config | **Single config file**; **local** use |
| Cursor invocation (v1) | **Fully automated** — orchestrator triggers Cursor (CLI/agent); no manual approval step required |

**Superseded for this iteration:** earlier idea of **archiving** audio to a separate folder — replaced by **delete-on-success**.

---

## Phone → host ingest (unchanged options)

How `.m4a` lands in the host inbox is still **your choice**. The pipeline only cares that **`.m4a`** files appear under the configured **inbox** path.

| Approach | Idea |
|----------|------|
| **Cloud sync folder** | iPhone saves into **iCloud Drive / Dropbox / Google Drive / OneDrive**; same folder on Mac = inbox. |
| **Voice Memos + Mac** | Sync to Mac → **export or copy** `.m4a` into inbox (manual, **Hazel**, or helper). |
| **AirDrop** | AirDrop to Mac → move into inbox. |
| **iOS Shortcuts** | Pick/record → **upload** to your **HTTPS** API that writes into inbox. Best for **short** clips; see **Shortcuts** below. |
| **Syncthing / Resilio** | Folder sync phone ↔ Mac. |
| **Third-party recorder** | **WebDAV / FTP / HTTP** or cloud folder also visible on Mac. |
| **Cable / Finder** | Import → drop into inbox. |

**Browser mic → web UI** remains **deferred** (not v1).

---

## Custom web UI (mic in browser) — *deferred / larger issue*

Idea: **MediaRecorder** in the browser → **upload** to a small backend → files in **inbox** (browser cannot write disk directly).

- **WireGuard:** private reachability; **does not** replace browser **secure context** for `getUserMedia`.
- **nginx HTTPS:** OK **if** cert is **trusted** on the phone and **hostname matches** cert (LE, internal CA, mkcert, etc.).
- **PWA home screen:** nicer UX; **does not** fix long / background recording limits on iOS WebKit.

**Status:** later track; v1 uses **files into inbox** (table above).

---

## Off-the-shelf apps (record → server / folder)

No common app **live-streams** mic into a custom web page; **record → file → upload/sync** matches this pipeline.

| Option | Notes |
|--------|------|
| **Voice Record Pro** | **FTP**, **WebDAV**, **HTTP POST**, major clouds; can target **nginx** or upload service on LAN/VPN. |
| **Voice Recorder (TapMedia)** | **WebDAV / FTP** to your server. |
| **Shortcuts** | **Record Audio** → **Get Contents of URL**; see length caveats below. |
| **Nextcloud (+ iOS app)** | Synced folder the Mac also sees. |
| **Documents by Readdle / FE File Explorer** | **SMB / WebDAV** save targets. |

### Shortcuts: recording length

- Apple does **not** clearly document a **max** for **Record Audio** (community **Record Video** ~10 min is a **different** action).
- **Practical:** shortcut often must stay **foregrounded**; lock/multitask can suspend; **large uploads** stress memory.
- **Heuristic:** Shortcuts for **short** clips; **long meetings** → sync folder, Voice Memos export, or **Voice Record Pro / WebDAV** unless you validate end-to-end.

---

## Decisions log (v1)

| # | Topic | Decision |
|---|-------|----------|
| 1 | **Cursor invocation** | **A — Fully automated** (orchestrator calls Cursor; no required manual IDE approval for v1) |
| 2 | **Note body** | **A — Summary-only** (no full transcript in the **meeting note**; raw text lives in **`transcripts/*.txt`** per decision 3) |
| 3 | **Raw Whisper `.txt`** | **B — Keep** — persist under vault **`transcripts/`** by default (configurable); **not** inlined in meeting note |
| 4 | **Vault mount** | **B — Dual bind only** *(original Docker design)* — **v1 local:** same **write scope** via config (**`Meetings/`** + **`transcripts/`** only); **Docker deferred** (decision 8) |
| 5 | **`Meetings/` layout + filename** | **A + 3** — **flat** under **`Meetings/`**; filenames **`YYYY-MM-DDTHH-mm-<slug>.md`** (time disambiguates multiple meetings per day). **`meeting_title`** still in frontmatter for display/search. |
| 6 | **whisper-cli language** | **A — Fixed `en`** |
| 7 | **Failure handling** | **A — `failed/`** — move **`.m4a`** + job artifacts there + log |
| 8 | **Docker** | **Deferred** — **v1 local macOS** only; containerize later if needed |
| 9 | **`transcript_path` in frontmatter** | **A — Yes** — every meeting note includes a wikilink / path to the **`transcripts/*.txt`** |

**Filename note:** Use **hyphens** in the time segment (`THH-mm`) so the name stays safe on common filesystems (avoid **`:`** in filenames).

*(Decisions 2 + 3: summary **note** has no pasted transcript; raw Whisper text **does** live under **`transcripts/`**.)*

---

## Open questions

**None** — remaining items moved to **Decisions log** (6–9) and **Locked decisions**. Implementation details (exact `failed/` location, `transcript_path` YAML vs wikilink-only) can be pinned when you build.

---

## Deferred / later

- [ ] **Docker / compose** — packaged service + volume layout (revisit dual-mount design when containerizing).
- [ ] **Custom browser-based recorder** + HTTPS upload service.
- [ ] **Audio archive** policy (if you ever want retention again).
- [ ] Additional ingest formats beyond **m4a** (ffmpeg allowlist).
- [ ] **Non-English** audio — switch whisper language from fixed **`en`** to auto or per-job config.

---

## Historical — implementation questions checklist

Early Q&A superseded by **Locked decisions** and **Decisions log**. **Open questions** section is cleared as of decisions **6–9** (language, failure path, local vs Docker, `transcript_path`).

---

## Related

- [[Tooling/whisper-cpp Setup]]
- [[Tooling/process-m4a-to-transcripts.sh]]
