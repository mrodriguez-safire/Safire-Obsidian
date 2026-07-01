---
type: research-log
project: NHR Battery Test Setup
title: Research Log — 2026-06-25
date: 2026-06-25
author: Claude (for Mario Rodriguez)
status: complete
tags:
  - battery-testing
  - nhr-9200
  - research-log
  - documentation
methods:
  - MCP nhr-safire-docs (D:\Safire)
  - PDF extraction (pdfplumber)
  - Web search (NHR, NI Enerchron, NI-XNET)
  - Online manual fetch (09-0314)
sources:
  - "NHR 9200 Hardware Reference Manual 09-0314 Rev R"
  - "NHR 9200 datasheet (web)"
  - "NHR next-gen battery test solutions guide (web)"
  - "NI KB Enerchron nrAdvancedConfig, NIXNET.dll"
  - "D:\\Safire\\NHR_Install\\PowerPanel-IVI-V2.4.0"
  - "D:\\Safire\\BMS SW\\docs\\ComBatUtil_Ghidra_IDA_Workflow.md"
related:
  - "[[00 - Hub]]"
  - "[[NHR Setup Guide]]"
  - "[[Documentation Library (D Safire)]]"
---

# Research Log — 2026-06-25

Session goal: deep-dive all available NHR documentation and produce a setup guide for Safire's 9200 + Enerchron + CAN rack stack.

---

## What was accessed

### Remote machine (`D:\Safire` via MCP)

| Path | Finding |
|------|---------|
| `NHR_Install\PowerPanel-IVI-V2.4.0\` | v2.4.0 installer, 9200-9300 IVI, Dec 2023 ReadMe |
| `NHR_Install\IVI InstrumentPanelV1.5.1 (2)\` | Additional IVI drivers (loads, analyzer, etc.) |
| `NHR_Install\PowerPanel-IVI-V2.4.0\Docs\09-0314.pdf` | Full hardware manual (also fetched online) |
| `NHR_Install\PowerPanel-IVI-V2.4.0\Docs\08-0417.pdf` | **Corrupted** — Word export artifact, unreadable |
| `NHR_Install\PowerPanel-IVI-V2.4.0\Docs\09-0345.pdf` | ~4 MB; title not extracted (needs `extract_first_pages.py`) |
| `NHR_DATA\Setup_Data_Dumps\setup01.tdms` | Sample Enerchron TDMS output |
| `BMS SW\` | ComBat Util, NI-XNET 26.3 installer, Ghidra CAN RE |
| `BMS SW\docs\ComBatUtil_Ghidra_IDA_Workflow.md` | BD Protocol CAN ID/payload RE workflow |

### PDF extraction (local)

- Downloaded + extracted **102 pages** of 09-0314 → `pdf_extracts/NHR_9200_manual.txt`
- Downloaded NHR datasheet + product guide → `pdf_extracts/`

### Web supplements

- NHR 9200 datasheet specs (480V/13A per module)
- Enerchron 2.0 role (test executive, variable formulas, multi-instrument)
- NI KB: Enerchron `nrAdvancedConfig.exe` Online checkbox; NI-XNET required for CAN
- NI cDAQ + NI-9862 = standard 1-port CAN module (8 ports → 8×9862 hypothesis)

---

## Key conclusions

1. **9200 ≠ CAN** — Ethernet/IVI only; BMS via separate NI rack on same PC.
2. **480V** — 13 A/phase per 12 kW module; wire/breaker tables in 09-0314 §2.7, §6.4.
3. **CAN rack** — Almost certainly NI cDAQ + NI-9862; confirm in NI MAX on site.
4. **Enerchron** — Requires Advanced Config Online; integrates cycler + CAN + chambers.
5. **Tal meeting note** — Equipment bought as lot; Tal said 208V 3-phase historically — **verify nameplate** for actual ordered voltage (Safire targeting 480V).
6. **NHR→NI acquisition** — Support may be slower; original hardware lead retired (per Tal).

---

## Scripts deployed to Windows (`D:\Safire\NHR_Install\`)

Run on the lab PC to index remaining PDFs:

```bat
python D:\Safire\NHR_Install\extract_first_pages.py
python D:\Safire\NHR_Install\batch_extract_all_pdfs.py
```

---

## Deliverables created

- [[NHR Setup Guide]] (+ topic splits below)
- Local copy: `/Users/safire/Documents/Claude/Projects/Battery testing/NHR_Setup_Guide.md`
- Obsidian project folder: `Projects/NHR Battery Test Setup/`

---

## Related

- [[00 - Hub]]
- [[Open Items]]
- [[Documentation Library (D Safire)]]
