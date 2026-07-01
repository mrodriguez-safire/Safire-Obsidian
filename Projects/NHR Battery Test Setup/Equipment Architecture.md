---
type: project-doc
project: NHR Battery Test Setup
title: Equipment Architecture
date: 2026-06-25
status: draft
tags:
  - battery-testing
  - nhr-9200
  - architecture
  - equipment
equipment:
  - NHR 9200
  - NHR 9210
  - Enerchron 2.0
  - NI cDAQ
  - NI-9862
related:
  - "[[00 - Hub]]"
  - "[[NHR Setup Guide]]"
  - "[[Network Ethernet and CAN]]"
  - "[[ComBat Util and BMS CAN Notes]]"
---

# Equipment Architecture

How Safire's NHR battery test cell components relate.

---

## NHR 9200 / 9210 — regenerative battery cycler

Each **12 kW DC power module** is an isolated bidirectional source/sink:

- **Charge:** up to 8 kW (source)
- **Discharge:** up to 12 kW (sink), ~87%+ regenerative to AC mains
- **Modes:** CC, CV, CP, CR; Standby; Battery emulation

| Cabinet | Modules | Use |
|---------|---------|-----|
| **9210** | 1 | Single channel |
| **9200** | Up to 3 | Multi-channel / parallel in one cabinet |

Scale to **12 modules / 144 kW** across multiple cabinets.

### Module types (4900 family) — confirm on site

| Module | Voltage | Max current | Power |
|--------|---------|-------------|-------|
| **4904** | 0–40 V | ±600 A | 8 kW src / 12 kW sink |
| **4912** | 0–120 V | ±200 A | 8 kW src / 12 kW sink |
| **4960** | 0–600 V | ±40 A | 8 kW src / 12 kW sink |

Front: UUT connectors, interlock, sync, status LEDs.  
Rear: 3-phase AC, Ethernet, E-stop.

---

## Built-in PowerPanel controller

Each cabinet includes:

- Industrial PC + touch panel (PowerPanel auto-starts)
- Internal Ethernet switch (modules + controller)
- Local macros, chart recorder, safety limits

PowerPanel ≠ Enerchron. Use PowerPanel for manual/simple tests; Enerchron for automated campaigns.

---

## Windows control PC

Runs:

- **Enerchron 2.0** — test sequences + data logging
- **NHR IVI / PowerPanel PC client**
- **LabVIEW + NHR drivers**
- **NI-XNET** — CAN for BMS
- **ComBat Util** — Safire BD/Comet battery CAN tool (`D:\Safire\BMS SW\`)

Communicates with 9200 **only via Ethernet**.

---

## CAN rack (8 front-panel ports)

**Not part of NHR 9200.** Likely:

- **NI cDAQ-9178** or **9188/9189** chassis
- **8× NI-9862** (1 CAN port each, DB-9)
- **NI-XNET** driver on control PC

**Purpose:** BMS telemetry and commands while 9200 handles pack power.

Evidence: `ni-xnet_26.3_online.exe`, ComBat Util, Enerchron CAN plugin needs `NIXNET.dll`.

Does **not** wire to 9200 — only to PC (USB or Ethernet).

---

## Enerchron 2.0

NHR test executive — orchestrates 9200 + CAN + ESPEC chambers + DAQ:

- Variable-based drive cycle formulas
- Long-duration logging (TDMS)
- Sequence Editor

See [[Enerchron and Software Stack]].

---

## Connection diagram

```
                    ┌─────────────────────────────────────────┐
                    │         Windows Control PC            │
                    │  Enerchron / LabVIEW / ComBat Util    │
                    │  NI-XNET          │  NHR IVI drivers  │
                    └────────┬──────────────────┬─────────────┘
                             │ Ethernet         │ USB/Ethernet
              ┌──────────────▼──────────┐   ┌──▼────────────────┐
              │   NHR 9200 Cabinet      │   │  NI cDAQ CAN    │
              │  PowerPanel + modules   │   │  8× NI-9862     │
              └───────────┬─────────────┘   └───┬─────────────┘
                          │ UUT ±               │ CAN_H/L
                     ┌────▼─────┐          ┌────▼─────┐
                     │ Battery  │◄─ CAN ──│   BMS    │
                     │  Pack    │          │  board   │
                     └──────────┘          └──────────┘

              ┌──────────────────────────┐
              │ 480V 3-phase facility    │
              └──────────────────────────┘
```

---

## D:\Safire inventory (remote)

| Path | Contents |
|------|----------|
| `NHR_Install\` | PowerPanel-IVI v2.4.0, IVI InstrumentPanel v1.5.1 |
| `NHR_DATA\Setup_Data_Dumps\` | `setup01.tdms` sample |
| `BMS SW\` | ComBat Util, NI-XNET, Ghidra RE |

---

## Related

- [[480V Power and Electrical]]
- [[Network Ethernet and CAN]]
- [[Meetings/2026-05-11T15-22-Voltaiq-consultation-with-Tal]] — lab inventory tour
- [[Meetings/2026-04-27T12-34-Danny-Hand-Off]] — Spot pack + CAN/DBC context
