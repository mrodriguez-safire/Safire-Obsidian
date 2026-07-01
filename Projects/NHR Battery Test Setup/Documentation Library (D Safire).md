---
type: reference
project: NHR Battery Test Setup
title: Documentation Library (D Safire)
date: 2026-06-25
status: draft
tags:
  - battery-testing
  - nhr-9200
  - documentation
  - pdf
remote_path: "D:\\Safire"
related:
  - "[[00 - Hub]]"
  - "[[Research Log - 2026-06-25]]"
---

# Documentation Library — D:\Safire

Remote Windows machine accessible via MCP (`nhr-safire-docs`). Primary install media and Safire BMS work.

---

## Installers

| Path | Version / purpose |
|------|-------------------|
| `NHR_Install\PowerPanel-IVI-V2.4.0\Setup.exe` | **9200-9300 IVI v2.4.0** (Dec 2023) |
| `NHR_Install\IVI InstrumentPanelV1.5.1 (2)\Setup.exe` | Extended IVI (loads, analyzer, OVPS) |
| `BMS SW\ni-xnet_26.3_online.exe` | NI-XNET driver |
| `BMS SW\ComBat Util 1.4.2\ComBatUtil.exe` | LabVIEW 20 BMS utility |

---

## PDF manuals — PowerPanel-IVI Docs

| Doc # | Status | Notes |
|-------|--------|-------|
| **09-0314** | ✅ Extracted | **9200/9210 Hardware Reference Rev R** — [online mirror](https://cse.sc.edu/~adowney2/resources/data_sheets/NHR_9200_manual.pdf) |
| **09-0345** | ⏳ | ~4 MB; title TBD — run extract script |
| **08-0417** | ❌ Corrupt | Unreadable Word export |
| **08-0331, 08-0332, 08-0402** | ⏳ | IVI/programmer refs |
| **09-0303** | ⏳ | Common software doc |

---

## PDF manuals — IVI InstrumentPanel Docs

| Doc # | Notes |
|-------|-------|
| **09-0299** | Getting Started with NHR IVI Drivers (~18 pp) |
| **09-0325** | 9200 test system / IVI / Python |
| **09-0281, 09-0293, 09-0299, 09-0304–09-0317, 09-0330, 09-0334, 09-0341, 09-0349** | Full set in `Docs\` — index with extract script |
| **NHR IVI Documentation.pdf** | Driver overview (root of installer) |
| **LXI DC Load Quick Setup.pdf** | LXI loads (if used) |
| **LXI DC Load Setup Guide.pdf** | LXI loads |

---

## Data samples

| File | Format |
|------|--------|
| `NHR_DATA\Setup_Data_Dumps\setup01.tdms` | Enerchron/NHR TDMS sample |

---

## BMS reverse engineering

| Path | Content |
|------|---------|
| `BMS SW\docs\ComBatUtil_Ghidra_IDA_Workflow.md` | Ghidra/IDA workflow for BD CAN protocol |
| `BMS SW\tools\ghidra\decomp\` | Decompiled CAN API functions |

See [[ComBat Util and BMS CAN Notes]].

---

## Extraction scripts (on Windows)

Created 2026-06-25:

```bat
python D:\Safire\NHR_Install\extract_first_pages.py
python D:\Safire\NHR_Install\batch_extract_all_pdfs.py
```

Output: `D:\Safire\NHR_Install\extracted_docs\`

Also: `encode_and_extract.py` for base64 transfer of key PDFs.

---

## Local mirrors (Mac)

| Path | Content |
|------|---------|
| `/Users/safire/Documents/Claude/Projects/Battery testing/NHR_Setup_Guide.md` | Full setup guide |
| `.../pdf_extracts/NHR_9200_manual.txt` | Extracted 09-0314 text |
| `.../pdf_extracts/NHR_9200_datasheet.txt` | Web datasheet |

---

## Related

- [[Research Log - 2026-06-25]]
- [[Templates/run-nhr-extract]] — Obsidian template for PDF extract
