#!/usr/bin/env python3
# =============================================================================
# File Purpose Summary
#   Keeps Safire Obsidian daily notes (files named YYYY-MM-DD.md under
#   Daily Notes/) linked in chronological order via wiki links, and ensures a
#   shared #daily tag for graph coloring. Re-run after adding new daily notes.
#
# Responsibilities & Behavior
#   - Discovers dated markdown files in the configured folder.
#   - Sorts them by date and builds previous/next neighbor links.
#   - Merges or prepends YAML frontmatter with tags: [daily].
#   - Replaces an existing "## 🔗 Daily chain" block so the script is idempotent.
#
# Context & Architectural Notes
#   Intended to be run from the vault root (or any cwd; script resolves paths
#   relative to this file). Obsidian core Daily Notes templates cannot emit
#   yesterday/tomorrow links without Templater; this script closes that gap.
#
# Created At (ISO): 2026-04-14T00:00:00Z
# Created At (PT): 2026-04-13 17:00:00 PDT
# Updated At (ISO): 2026-04-14T00:00:00Z
# Updated At (PT): 2026-04-13 17:00:00 PDT
# Updated By: AI
# =============================================================================

from __future__ import annotations

import re
from datetime import date, datetime
from pathlib import Path

VAULT_ROOT = Path(__file__).resolve().parent.parent
DAILY_FOLDER = VAULT_ROOT / "Daily Notes"
DATE_STEM = re.compile(r"^(\d{4}-\d{2}-\d{2})\.md$")
CHAIN_HEADER = "## 🔗 Daily chain"
CHAIN_PATTERN = re.compile(
    rf"^{re.escape(CHAIN_HEADER)}\n[^\n]*(?:\n[^\n]*)?\n?",
    re.MULTILINE,
)


def parse_note_date(path: Path) -> date | None:
    m = DATE_STEM.match(path.name)
    if not m:
        return None
    return datetime.strptime(m.group(1), "%Y-%m-%d").date()


def strip_chain_section(text: str) -> str:
    return CHAIN_PATTERN.sub("", text).lstrip("\n")


def ensure_daily_tag_in_frontmatter(fm: str) -> str:
    fm = fm.rstrip()
    if not fm.strip():
        return "tags:\n  - daily"

    if re.search(r"(?m)^tags:\s*$", fm):
        if re.search(r"(?m)^\s*-\s+daily\s*$", fm):
            return fm
        lines = fm.split("\n")
        out = []
        i = 0
        while i < len(lines):
            out.append(lines[i])
            if re.match(r"^tags:\s*$", lines[i]):
                i += 1
                while i < len(lines) and re.match(r"^\s+-\s+", lines[i]):
                    out.append(lines[i])
                    i += 1
                out.append("  - daily")
                continue
            i += 1
        return "\n".join(out)

    if re.search(r"(?m)^tags:\s*\[", fm):
        if re.search(r"\bdaily\b", fm):
            return fm
        return re.sub(
            r"(?m)^(tags:\s*\[)([^\]]*)(\])",
            lambda m: f"{m.group(1)}{m.group(2).rstrip(', ')}, daily{m.group(3)}"
            if m.group(2).strip()
            else f"{m.group(1)}daily{m.group(3)}",
            fm,
            count=1,
        )

    return fm + "\ntags:\n  - daily"


def split_frontmatter(text: str) -> tuple[str | None, str]:
    if not text.startswith("---\n"):
        return None, text
    end = text.find("\n---\n", 4)
    if end == -1:
        return None, text
    body = text[end + 5 :]
    fm_inner = text[4:end]
    return fm_inner, body


def build_chain_line(prev_d: date | None, next_d: date | None) -> str:
    if prev_d and next_d:
        return f"← [[{prev_d.isoformat()}]] · [[{next_d.isoformat()}]] →"
    if prev_d:
        return f"← [[{prev_d.isoformat()}]]"
    if next_d:
        return f"[[{next_d.isoformat()}]] →"
    return "_No other daily notes yet._"


def process_file(path: Path, prev_d: date | None, next_d: date | None) -> None:
    raw = path.read_text(encoding="utf-8")
    fm_inner, body = split_frontmatter(raw)

    body = strip_chain_section(body)

    if fm_inner is None:
        new_fm = ensure_daily_tag_in_frontmatter("")
        out = f"---\n{new_fm}\n---\n\n{CHAIN_HEADER}\n{build_chain_line(prev_d, next_d)}\n\n{body.lstrip()}"
    else:
        new_fm = ensure_daily_tag_in_frontmatter(fm_inner)
        out = f"---\n{new_fm}\n---\n\n{CHAIN_HEADER}\n{build_chain_line(prev_d, next_d)}\n\n{body.lstrip()}"

    if out != raw:
        path.write_text(out, encoding="utf-8")
        print(f"updated: {path.relative_to(VAULT_ROOT)}")


def main() -> None:
    if not DAILY_FOLDER.is_dir():
        raise SystemExit(f"Missing folder: {DAILY_FOLDER}")

    dated = sorted(
        (p for p in DAILY_FOLDER.glob("*.md") if parse_note_date(p) is not None),
        key=lambda p: parse_note_date(p),  # type: ignore[arg-type, return-value]
    )

    if not dated:
        print("No YYYY-MM-DD.md files found in Daily Notes/")
        return

    for i, path in enumerate(dated):
        prev_date = parse_note_date(dated[i - 1]) if i > 0 else None
        next_date = parse_note_date(dated[i + 1]) if i + 1 < len(dated) else None
        process_file(path, prev_date, next_date)

    print(f"Chained {len(dated)} daily note(s).")


if __name__ == "__main__":
    main()
