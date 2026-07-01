---
type: design-doc
project: NHR Battery Test Setup
title: Battery Test Data Pipeline Design
date: 2026-06-12
updated: 2026-06-25
author: Mario Rodriguez / Claude
status: draft
tags:
  - battery-testing
  - data-pipeline
  - postgresql
  - tdms
  - nhr-9200
  - maccor
equipment:
  - NHR 9200
  - Maccor
  - Enerchron 2.0
local_mirror: "/Users/safire/Documents/Claude/Projects/Battery testing/battery-data-system-design.md"
related:
  - "[[00 - Hub]]"
  - "[[Enerchron and Software Stack]]"
  - "[[Meetings/2026-05-11T15-22-Voltaiq-consultation-with-Tal]]"
---

# Battery Test Data Pipeline Design

> Durable, queryable home for NHR + Maccor + mixed-vendor battery test data.  
> Full version: `/Users/safire/Documents/Claude/Projects/Battery testing/battery-data-system-design.md`

---

## Purpose

Safire is bringing **NHR 9200** (and Maccor, ESPEC, etc.) online. Test data must be:

- Searchable by **any attribute** (duration, chemistry, temperature, cycler, …)
- **Archived raw** for long-term reproducibility
- Accessible via **web UI** for less-technical team members

**Scale:** Moderate — multi-channel, multi-day tests, tens–hundreds GB/year, on-prem.

---

## Core principle: two data shapes

| Shape | Storage | Examples |
|-------|---------|----------|
| **Metadata + per-cycle summaries** | PostgreSQL | capacity, CE, DCIR, rest times, test type |
| **Raw waveforms** | Files on NAS (path in DB) | TDMS, vendor exports, high-frequency traces |

Don't put raw waveforms in the hot query path.

---

## Architecture

```
[NHR PC / Enerchron TDMS]  [Maccor PC]  [other cyclers]
            \                  |              /
             \                 v             /
              → Harvester (watch folders, parse, checksum)
                    |                    |
                    v                    v
              PostgreSQL            Raw archive (NAS)
              test + cycle          original + optional Parquet
                    |
                    v
              Metabase / web UI + Python API
```

**NHR format:** Enerchron outputs **TDMS** (see `D:\Safire\NHR_DATA\Setup_Data_Dumps\setup01.tdms`). Parser likely net-new — confirm column mapping from live exports.

---

## Schema sketch

- **`test`** — catalog row (cell, equipment, channel, type, schedule, times, jsonb extras)
- **`cycle`** — per-cycle summaries (Ah, CE, R, V/I stats, rest durations)
- **Lookups:** `cell`, `equipment`, `test_type`, `raw_file` (path + SHA-256)

Hybrid typed columns + **jsonb** for rare attributes (avoid pure EAV).

---

## Ingestion tools to evaluate

- **BattETL** — cycle stats → PostgreSQL
- **BEEP** — parsers + features
- **Galvanalyser** — reference architecture (Harvester pattern)
- **BDF** (Battery Data Alliance) — internal vocabulary/units

---

## Recommended stack

| Layer | Choice |
|-------|--------|
| DB | PostgreSQL |
| Ingestion | Harvester + NHR TDMS parser + BattETL/BEEP for others |
| Archive | Original files + Parquet, checksummed |
| UI | Metabase/Superset first |

---

## Phased build

1. Schema + **one NHR test** end-to-end
2. Metabase for search/plot
3. Add Maccor + other vendors
4. Automate folder-watch ingestion
5. Backups, roles, provenance

---

## Open questions

- Exact NHR/Enerchron TDMS channel naming (need sample exports post-setup)
- Full attribute list for typed columns
- NAS location for raw archive
- Per-user access restrictions?

---

## Related

- [[Enerchron and Software Stack]] — TDMS output path
- [[Meetings/2026-05-11T15-22-Voltaiq-consultation-with-Tal]] — "data AI team consumes"
- [[Open Items]] — pipeline integration medium-term
