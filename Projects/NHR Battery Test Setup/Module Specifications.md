---
type: reference
project: NHR Battery Test Setup
title: Module Specifications
date: 2026-06-25
status: draft
tags:
  - battery-testing
  - nhr-9200
  - specifications
source_doc: "NHR 09-0314 Rev R §6, §10-12"
related:
  - "[[00 - Hub]]"
  - "[[NHR Setup Guide]]"
  - "[[480V Power and Electrical]]"
---

# Module Specifications — NHR 9200 / 4900 Family

Source: **09-0314 Rev R**.

---

## System-level (9200/9210)

| Spec | Value |
|------|-------|
| Expandability | 1–12 modules, up to **144 kW** parallel |
| Modes | Charge, Discharge, Standby, Battery emulation |
| Control | CC, CV, CP, CR |
| Transition | < 1 ms |
| Cabinet (3-mod) | 72" H × 28" W × 31" D; ~1475 lb |
| Isolation | 1000 VAC in→DC out; 1000 VAC in→chassis |
| Comms | **Ethernet 100BASE-T** |

---

## Model 4904 — 40 V / 600 A

| Spec | Value |
|------|-------|
| Charge | 0–40 V, 8 kW, 600 A |
| Discharge | 1–40 V, 12 kW, 600 A (derates below 1 V) |
| Parallel | Up to 12 modules |
| V prog accuracy | 0.1% set + 0.1% range |
| I prog accuracy | 0.2% set + 0.2% range |
| V measure | 0.05% rdg + 0.05% range |
| I measure | 0.1% rdg + 0.1% range |
| 480 VAC | **13 A / phase / module** |
| UUT isolation | 600 V to chassis |

---

## Model 4912 — 120 V / 200 A

| Spec | Value |
|------|-------|
| Charge | 0–120 V, 8 kW, 200 A |
| Discharge | 4–120 V, 12 kW, 200 A |
| Min discharge | Below 4 V, I→0 |
| 480 VAC | **13 A / phase / module** |

---

## Model 4960 — 600 V / 40 A

| Spec | Value |
|------|-------|
| Charge | 0–600 V, 8 kW, 40 A |
| Discharge | 10–600 V, 12 kW, 40 A |
| Min discharge | Below 10 V, I derates |
| UUT isolation | 1000 V to chassis |
| 480 VAC | **13 A / phase / module** |

---

## Common per-module

| Item | Value |
|------|-------|
| Module size | 14" H × 24" W × 23" D |
| Module weight | ~100 lb (45.5 kg) |
| Temp | 0–35 °C full power |
| Cooling | Front intake, rear exhaust |
| Leakage (disabled) | ≤ 250 µA + 10 µA/V @ 27 °C |

---

## Related

- [[480V Power and Electrical]]
- [[Equipment Architecture]]
