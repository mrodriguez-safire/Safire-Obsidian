---
type: project-doc
project: NHR Battery Test Setup
title: Enerchron and Software Stack
date: 2026-06-25
status: draft
tags:
  - battery-testing
  - nhr-9200
  - enerchron
  - powerpanel
  - ivi
  - software
related:
  - "[[00 - Hub]]"
  - "[[Network Ethernet and CAN]]"
  - "[[First-Time Setup Checklist]]"
  - "[[Battery Test Data Pipeline Design]]"
---

# Enerchron and Software Stack

---

## Three control paths (NHR standard)

| Option | Best for |
|--------|----------|
| **PowerPanel / touch panel** | Manual checks, simple macros |
| **Enerchron 2.0** | Long cycling, drive cycles, multi-instrument |
| **Custom IVI / LabVIEW** | Existing automation, ComBat Util |

---

## Enerchron 2.0

Test executive for battery labs:

- **Sequence Editor** — steps, loops, formulas
- **Variable-based drive cycles** — FUDS, SFUDS, scale to UUT
- **Multi-instrument** — 9200 + CAN + ESPEC + DAQ
- **TDMS data logging** — see sample `D:\Safire\NHR_DATA\Setup_Data_Dumps\setup01.tdms`

### vs PowerPanel

| PowerPanel | Enerchron |
|------------|-----------|
| Quick manual | Multi-day campaigns |
| Single instrument | BMS-conditional tests |
| On-cabinet UI | Coordinated multi-channel |

### First-time config

1. Complete install order below (incl. NI-XNET if using CAN)
2. Run `C:\Program Files (x86)\NH Research\Enerchron\nrAdvancedConfig.exe`
3. Enable **Online** checkbox (fixes boot registry error — NI KB `kA0VU0000007BBd0AM`)
4. Add hardware in Enerchron matching **System Configurator** names
5. Import CAN database if using BMS
6. Short validation test at low current

---

## Installation order (Windows control PC)

| Step | Software | Source |
|------|----------|--------|
| 1 | Windows updates + .NET 4.0+ | DotNetFX40 in installer |
| 2 | IVI Shared Components 2.1.0 | PowerPanel installer |
| 3 | **PowerPanel-IVI V2.4.0** | `D:\Safire\NHR_Install\PowerPanel-IVI-V2.4.0\Setup.exe` |
| 4 | NHR DC Power Module IVI + Core | Same |
| 5 | **Reboot** | Required |
| 6 | **System Configurator** — discover modules | Start menu |
| 7 | NI-DAQmx / NI MAX | ni.com (if cDAQ CAN) |
| 8 | **NI-XNET 26.x** | `D:\Safire\BMS SW\ni-xnet_26.3_online.exe` |
| 9 | LabVIEW Run-Time 20.0 | ni.com (ComBat Util) |
| 10 | **Enerchron 2.0** + plugins | NHR/NI media |
| 11 | **nrAdvancedConfig** → Online | See above |
| 12 | ComBat Util (optional) | `D:\Safire\BMS SW\` |

**Optional:** `IVI InstrumentPanelV1.5.1 (2)\Setup.exe` — DC Load, analyzer, OVPS drivers.

Installer caption: **"NHR 9200-9300 IVI System Installation"** (Dec 2023, v2.4.0).

---

## System Configurator workflow

1. File → New or Open configuration
2. Autofill → Setup → drag **EthernetHost Port**
3. Autofill → Search for Devices (Online mode only)
4. Accept defaults for parallel groups / naming
5. Save as default configuration

Modules must appear here before IVI/Enerchron can control them.

---

## Alternative: NI NHR Power Electronics Driver

- LabVIEW 2021+, Windows 10 64-bit
- Examples: `LabVIEW\examples\EA PSB\`
- Supports 9200/9300 — may coexist with or replace legacy IVI path depending on generation

---

## Data output

- Enerchron → **TDMS** files
- Ingestion target: [[Battery Test Data Pipeline Design]] (PostgreSQL metadata + file archive)

---

## Related

- [[Documentation Library (D Safire)]]
- [[Meetings/2026-05-11T15-22-Voltaiq-consultation-with-Tal]] — Windows 10 + NHR VM package
