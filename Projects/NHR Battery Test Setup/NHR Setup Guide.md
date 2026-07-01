---
type: project-doc
project: NHR Battery Test Setup
title: NHR Setup Guide
date: 2026-06-25
author: Mario Rodriguez / Claude
status: draft
doc_id: NHR-SETUP-001
tags:
  - battery-testing
  - nhr-9200
  - enerchron
  - setup-guide
  - safire-lab
equipment:
  - NHR 9200
  - Enerchron 2.0
  - PowerPanel
  - NI-XNET
sources:
  - "NHR 09-0314 Rev R"
  - "D:\\Safire\\NHR_Install"
  - "NI Enerchron KB"
related:
  - "[[00 - Hub]]"
  - "[[Equipment Architecture]]"
  - "[[480V Power and Electrical]]"
  - "[[Network Ethernet and CAN]]"
  - "[[Enerchron and Software Stack]]"
  - "[[First-Time Setup Checklist]]"
  - "[[Module Specifications]]"
  - "[[Documentation Library (D Safire)]]"
  - "[[Troubleshooting and Safety]]"
  - "[[Open Items]]"
---

# NHR Battery Test Equipment — Setup Guide for Safire

**Audience:** Safire engineering team (starting from zero)  
**Contact:** mrodriguez@safire.co  
**Prepared:** 2026-06-25  

See also: topic splits in this folder for focused reading.

---

## Executive summary

Safire's NHR battery test line is a **modular, regenerative battery cycler system**:

| Component | Role |
|-----------|------|
| **NHR 9200 cabinet(s)** | Regenerative charge/discharge hardware |
| **Built-in touch-panel PC (PowerPanel)** | Local operator UI; macros and charts |
| **Windows control PC** | Enerchron 2.0, IVI, LabVIEW, NI-XNET, ComBat Util |
| **CAN rack (8 ports)** | **Separate** — NI-XNET BMS communication, not cycler control |
| **Enerchron 2.0** | Test executive for automated multi-instrument sequences |

**Critical path to first test:**

1. Install **480V 3-phase** per cabinet → [[480V Power and Electrical]]
2. Wire **Ethernet** PC ↔ 9200 (private 192.168.0.x) → [[Network Ethernet and CAN]]
3. Install **PowerPanel-IVI** + **System Configurator** → [[Enerchron and Software Stack]]
4. Install **NI-XNET** before Enerchron CAN plugin
5. Configure **nrAdvancedConfig.exe** → Online

The 9200 has **no native CAN**. BMS always goes through the CAN rack on the PC.

---

## Detailed sections (split notes)

| Section | Note |
|---------|------|
| Equipment identification & wiring diagram | [[Equipment Architecture]] |
| 480V power, breakers, wire gauge | [[480V Power and Electrical]] |
| Ethernet, CAN rack, System Configurator | [[Network Ethernet and CAN]] |
| Enerchron, PowerPanel, install order | [[Enerchron and Software Stack]] |
| Phase A–E checklists | [[First-Time Setup Checklist]] |
| 4904 / 4912 / 4960 specs | [[Module Specifications]] |
| PDF library on D:\Safire | [[Documentation Library (D Safire)]] |
| Errors and safety | [[Troubleshooting and Safety]] |
| Blockers and follow-ups | [[Open Items]] |
| BMS CAN reverse engineering | [[ComBat Util and BMS CAN Notes]] |
| Test data architecture | [[Battery Test Data Pipeline Design]] |

---

## Architecture (summary)

```
Windows PC ──Ethernet──► NHR 9200 (charge/discharge)
         └── USB/Eth ──► NI CAN rack ──► BMS
480V 3-phase ──► 9200 cabinet
```

**Control options:**

1. Touch panel / PowerPanel only
2. External PC + IVI drivers
3. Enerchron 2.0 (recommended for cycling campaigns)

---

## Context from prior Safire meetings

> Tal (Voltaiq, 2026-05-11) noted NHR 9200s in the lot, **208V 3-phase** in his understanding, Windows 10 + VM from NHR/NI, and that original NHR hardware support is diminished post-NI acquisition. **Verify nameplate** — this guide assumes **480V** per Safire's current plan.

See [[Meetings/2026-05-11T15-22-Voltaiq-consultation-with-Tal]].

---

## Quick reference card

```
POWER ON:  Facility ON → ON/STANDBY=ON → Module breakers ON → PowerPanel
POWER OFF: Shutdown PowerPanel → Breakers OFF → ON/STANDBY=STANDBY

480V 1-module: 15A breaker, 12 AWG, 13 A/phase
480V 3-module: 15A/module, 8 AWG, 38 A/phase total

PC: 192.168.0.x → 9200 bottom RJ45
Module default IP: 192.168.0.2 (DIP SW1 right)

Software: PowerPanel-IVI → System Configurator → NI-XNET → Enerchron (Online)
CAN rack: to PC only — NOT to 9200

Web default password: password
NHR support: (949) 474-3900
```

---

*Synthesized from NHR 09-0314 Rev R, local install media, and NI KB. Verify electrical work against nameplate and local codes.*
