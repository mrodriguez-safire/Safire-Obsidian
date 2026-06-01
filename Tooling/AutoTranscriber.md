---
type: reference
status: active
domain: productivity-automation
project_area: meeting-transcription
tool_name: AutoTranscriber
repo_path: /Users/safire/tools/AutoTranscriber
stack:
  - python
  - ffmpeg
  - whisper-cli
  - cursor-agent
  - obsidian
tags:
  - tooling
  - automation
  - speech-to-text
  - autotranscriber
date: 2026-04-15
---

# AutoTranscriber (local tool)

**AutoTranscriber** is a small Python package that lives at **`/Users/safire/tools/AutoTranscriber`**. It watches an **inbox** for new **`.m4a`** files, normalizes audio with **ffmpeg**, transcribes with **whisper-cli**, then runs the **Cursor agent** headlessly so the agent creates a **summary-only** meeting note under the vault **`Meetings/`** folder. Raw Whisper output is kept as **`.txt`** under **`transcripts/`**. On success the original **`.m4a`** and scratch **`.wav`** are deleted; on failure, involved files are moved to **`<inbox>/<failed_subdir>/`** (default **`failed/`**).

This note documents the **implemented** tool. For the broader product/design spec (phone ingest options, deferred Docker, etc.), see [[Tooling/Meeting Recording to Obsidian Pipeline]] and [[Tooling/whisper-cpp Setup]].

---

## Quick start

```bash
cd /Users/safire/tools/AutoTranscriber
python3 -m venv .venv
source .venv/bin/activate
pip install -e .
cp config.example.yaml config.yaml
# Edit config.yaml — vault_root, inbox, whisper.model, paths
autotranscriber --config /Users/safire/tools/AutoTranscriber/config.yaml watch
```

**One-shot** (test a single file):

```bash
autotranscriber --config /path/to/config.yaml process /path/to/recording.m4a
```

**Prerequisites on PATH:** `ffmpeg`, `whisper-cli`, and the **`cursor`** CLI. Non-interactive agent runs need auth, e.g. `cursor agent login` or `CURSOR_API_KEY`. Confirm with `cursor agent status`.

---

## End-to-end flow

```mermaid
flowchart LR
  inbox[Inbox .m4a]
  stable[Wait until file size stable]
  wav[ffmpeg → 16 kHz mono WAV]
  txt[whisper-cli → .txt in vault]
  agent[cursor agent → write Meetings/*.md]
  ok[Delete .m4a + scratch WAV]
  inbox --> stable --> wav --> txt --> agent --> ok
  txt -.-> transcripts[transcripts/ kept]
```

1. **Watch** — `watchdog` observes the inbox (non-recursive). New **`.m4a`** files are queued; a **thread pool** with **one worker** avoids blocking the observer.
2. **Stability** — `wait_until_file_stable` polls size until it stops changing (handles cloud sync / copy-in-progress).
3. **Skip if duplicate** — If **`Meetings/<stem>.md`** already exists, the job is skipped (no overwrite).
4. **Stem** — `job_stem` builds **`YYYY-MM-DDTHH-mm-<slug>`** from *now* plus a sanitized slug from the **`.m4a`** basename (hyphenated time for safe filenames).
5. **Convert** — ffmpeg: **16 kHz, mono, `pcm_s16le`** WAV under **`scratch_dir`**.
6. **Transcribe** — `whisper-cli` with configured model, **`-l` language**, **`-t` threads**, **`-otxt`**, **`-of`** prefix so output is **`transcripts/<stem>.txt`**.
7. **Agent** — Prompt is built from the bundled template (or **`cursor_agent.prompt_template`**) with placeholders replaced; **`cursor agent --print --trust --workspace <vault_root> --force`** (+ optional **`--model`**, **`extra_args`**) runs with the full prompt as the final argument. Workspace is **`vault_root`** so the agent can write only where you allow (by convention: **`Meetings/`**).
8. **Success** — If **`Meetings/<stem>.md`** exists, delete inbox **`.m4a`** and scratch **`.wav`**; keep **`transcripts/<stem>.txt`**.
9. **Failure** — On any exception, move **`m4a`** and any existing job artifacts (**`.wav`**, **`.txt`**) to **`failed/`** (name collision gets a timestamp suffix).

---

## Configuration (`config.yaml`)

| Area | Role |
|------|------|
| **`vault_root`** | Obsidian vault root — passed to Cursor as **`--workspace`**. |
| **`inbox`** | Folder watched for **`.m4a`**. |
| **`failed_subdir`** | Subdirectory under inbox for failures (default **`failed`**). |
| **`scratch_dir`** | Temp WAV location. |
| **`meetings_subdir`**, **`transcripts_subdir`** | Under **`vault_root`** (defaults **`Meetings`**, **`transcripts`**). |
| **`whisper.*`** | **`binary`**, **`model`** (GGML file), **`language`**, **`threads`**. |
| **`ffmpeg.binary`** | `ffmpeg` path/name. |
| **`cursor_agent`** | **`binary`** (`cursor`), optional **`model`**, **`extra_args`** (e.g. `["--sandbox", "disabled"]` if writes are blocked), optional **`prompt_template`** path. |
| **`logging`** | **`level`**, optional **`file`**. |

Paths in YAML can be relative to the **config file’s directory**.

---

## Python package layout (high level)

| Module | Role |
|--------|------|
| **`cli.py`** | Subcommands **`watch`** and **`process`**; loads config, logging, **`JobProgressDisplay`**. |
| **`watcher.py`** | **`watchdog`** observer + **`M4aHandler`**; debounces duplicate events per path. |
| **`pipeline.py`** | **`process_m4a`** — full job orchestration and **`move_to_failed`**. |
| **`convert.py`** | ffmpeg WAV normalization. |
| **`transcribe.py`** | whisper-cli invocation. |
| **`note_agent.py`** | Load **`meeting_note.md`** template; substitute placeholders; run **`cursor agent`**. |
| **`naming.py`** | **`job_stem`**, **`sanitize_slug`**. |
| **`fsutil.py`** | **`wait_until_file_stable`**. |
| **`config.py`** | YAML → **`AppConfig`**; creates expected dirs; validates whisper model file exists. |
| **`data/prompts/meeting_note.md`** | Default agent prompt (`{{TRANSCRIPT_PATH}}`, `{{MEETING_NOTE_PATH}}`, `{{TRANSCRIPT_WIKILINK}}`, etc.). |

**Dependencies:** PyYAML, watchdog, rich (see **`pyproject.toml`**).

---

## Cursor agent prompt placeholders

The default template instructs the agent to **create only** the meeting note file, with YAML frontmatter including **`transcript_path`** as a wikilink **`[[transcripts/<stem>.txt]]`**, and a **summary-only** body (no full transcript paste). Placeholders include transcript and meeting paths, job date, source basename, whisper model filename, and prompt version **`meeting_note:v1`**.

Override the template via **`cursor_agent.prompt_template`** in **`config.yaml`**.

---

## Troubleshooting

- **Agent cannot write `Meetings/`** — Try **`cursor_agent.extra_args: ["--sandbox", "disabled"]`** (see project **`README.md`**).
- **Logs** — Set **`logging.file`** in config and tail while **`watch`** runs.
- **Rich UI** — Progress phases appear on stderr during **`process`** / **`watch`** jobs.

---

## Related

- [[Tooling/Meeting Recording to Obsidian Pipeline]] — design spec and roadmap (ingest options, decisions).
- [[Tooling/whisper-cpp Setup]] — **whisper-cli** / models on macOS.
