---
type: project-hub
project: NHR Battery Test Setup
title: NHR Battery Test Setup — Hub
date: 2026-06-25
author: Mario Rodriguez / Claude
status: active
owner: mrodriguez@safire.co
tags:
  - battery-testing
  - nhr-9200
  - enerchron
  - safire-lab
  - project-hub
equipment:
  - NHR 9200
  - NHR 9210
  - Enerchron 2.0
  - NI-XNET
  - NI cDAQ / NI-9862
  - Maccor cycler
  - ESPEC thermal chamber
location:
  remote_docs: "D:\\Safire"
  local_docs: "/Users/safire/Documents/Claude/Projects/Battery testing/"
sources:
  - "NHR doc 09-0314 Rev R (9200 Hardware Reference Manual)"
  - "D:\\Safire\\NHR_Install"
  - "NI Enerchron knowledge base"
  - "Safire ComBat Util BMS RE notes"
related:
  - "[[NHR Setup Guide]]"
  - "[[Research Log - 2026-06-25]]"
  - "[[Open Items]]"
  - "[[Meetings/2026-05-11T15-22-Voltaiq-consultation-with-Tal]]"
  - "[[Meetings/2026-05-11T12-46-Bevco-consultation-with-Hugo]]"
  - "[[Meetings/2026-04-27T12-34-Danny-Hand-Off]]"
  - "[[Battery Test Data Pipeline Design]]"
---

# NHR Battery Test Setup — Hub

> **Goal:** Bring Safire's purchased NHR 9200 battery cyclers, CAN/BMS rack, and Enerchron 2.0 stack online for pack characterization (DCIR, capacity, drive cycle, HPPC) with BMS integration.

**Status:** Documentation complete (2026-06-25); **480V facility power not yet installed**; on-site inventory TBD.

---

## Quick links

| Doc | Purpose |
|-----|---------|
| [[NHR Setup Guide]] | **Master setup guide** — start here |
| [[First-Time Setup Checklist]] | Phase A–E checklists + quick reference card |
| [[Equipment Architecture]] | What each box is and how they connect |
| [[480V Power and Electrical]] | 3-phase wiring, breaker/wire sizing, regenerative notes |
| [[Network Ethernet and CAN]] | 9200 LAN, System Configurator, CAN rack, BMS |
| [[Enerchron and Software Stack]] | Install order, Enerchron config, control options |
| [[Module Specifications]] | 4904 / 4912 / 4960 specs |
| [[Documentation Library (D Safire)]] | PDF index on Windows machine |
| [[ComBat Util and BMS CAN Notes]] | Safire BMS reverse-engineering context |
| [[Battery Test Data Pipeline Design]] | PostgreSQL + TDMS data architecture |
| [[Troubleshooting and Safety]] | Errors, network, Enerchron fixes |
| [[Open Items]] | Blocking tasks and follow-ups |
| [[Research Log - 2026-06-25]] | How this doc set was produced |

---

## System at a glance

```
Windows PC ──Ethernet──► NHR 9200 (charge/discharge)
         └── USB/Eth ──► NI CAN rack (8 ports) ──► BMS
         └── Enerchron 2.0 orchestrates both
480V 3-phase ──► each 9200 cabinet (NOT the CAN rack)
```

**Key insight:** The 9200 has **no native CAN**. The 8-port rack is for **BMS communication** via NI-XNET on the PC.

---

## Critical path (current blockers)

1. **480V 3-phase** facility feed per cabinet nameplate → [[480V Power and Electrical]]
2. **On-site inventory** — module type (4904/4912/4960), CAN rack model, control PC identity
3. **Software bring-up** — PowerPanel-IVI → System Configurator → NI-XNET → Enerchron Online
4. **BMS CAN IDs** — ComBat Util RE incomplete; see [[ComBat Util and BMS CAN Notes]]

---

## External resources

- Remote file share (MCP): `D:\Safire`
- NHR 9200 manual (online): [09-0314 PDF](https://cse.sc.edu/~adowney2/resources/data_sheets/NHR_9200_manual.pdf)
- NHR / NI support: (949) 474-3900

---

## Related vault notes

### Consultant / planning meetings
- [[Meetings/2026-05-11T15-22-Voltaiq-consultation-with-Tal]] — NHR/Maccor/ESPEC inventory, Windows 10 VM, offload scope
- [[Meetings/2026-05-11T12-46-Bevco-consultation-with-Hugo]] — DCIR/capacity/drive cycle, BMS, lab timeline
- [[Meetings/2026-04-27T12-34-Danny-Hand-Off]] — Spot pack, CAN/DBC, lab walkthrough, NHR connectors

### Product / BMS
- [[ARES/ARES Battery Pack — BMS Sourcing]] — ARES pack BMS selection (parallel test program)

### Facility
- [[Planning/Safire new facility infrastrucure]] — facility power/buildout (480V coordination)

### Data platform
- [[Battery Test Data Pipeline Design]] — long-term test data storage (TDMS harvester → PostgreSQL)

---

## Local file mirror

Canonical markdown also saved at:
`/Users/safire/Documents/Claude/Projects/Battery testing/NHR_Setup_Guide.md`

Extracted PDF text: `/Users/safire/Documents/Claude/Projects/Battery testing/pdf_extracts/`
