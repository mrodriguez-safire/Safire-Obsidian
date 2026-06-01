---
title: Bolt Hardware — Meeting Notes & Action Items
date: 2026-03-25
type: meeting-notes
status: active
project: Bolt
tags:
  - bolt
  - hardware
  - MVP
  - telemetry
  - battery
  - LoRa
  - EOS
  - engineering
  - drone
  - action-items
participants:
  - Al
related:
  - "[[US-02 Squadron Commander]]"
---

# ⚡ Bolt Hardware — Meeting Notes & Action Items
*Engineering Internal | 2026-03-25 | Project: [[Bolt]]*

---

## 🧭 Context & Background

**Bolt** is a hardware device that plugs into a drone (or other powered asset) and transmits power telemetry back to the **EOS dashboard** over the **LoRa (War) network**. The goal is to give operators and commanders situational awareness of battery health across a swarm or fleet — without requiring any manual configuration by the field tech.

The device is designed to be **zero-config and dummy-proof**: plug it in, and it works. Field techs (ATACs) should be able to deploy a 10-pack without needing to configure anything.

**Current telemetry transmitted:** Voltage + Current only (2 signals). Nothing more in v1.

**Network:** LoRa-based mesh. Payloads are ~100–200 bytes (small JSON packets). Bandwidth is constrained — kilobytes at a time.

---

## 🔑 Key Decisions & Clarifications

### State of Charge (SOC)
- SOC is **not calculated on-device** in MVP — it is derived cloud-side at EOS from the voltage + current stream.
- LiIon SOC is non-trivial: accurate calculation requires a known 100% baseline and continuous coulomb counting (measuring cumulative work units over time).
- **Problem:** With intermittent LoRa connectivity, the cloud loses the data stream. When Bolt reconnects, EOS may show a stale/wrong SOC estimate because it doesn't know what the drone was doing while offline.
- **Near-term mitigation:** On-device memory buffers data during offline periods and backfills to EOS on reconnect. The acceptable offline window (minutes vs. hours vs. days) needs to be defined — it directly affects how much bandwidth is needed on reconnect.
- For MVP, the team will **assume a full-charge starting point** (100% baseline set at plug-in after a full charge). Field techs should plug Bolt in fresh off the charger.

### Reset Button (Critical)
- When Bolt is unplugged from one battery and plugged into another, it **must not carry over the previous battery's history/profile**.
- Different batteries have different voltage profiles (e.g., 16V vs. 48V) — old calibration data will produce wrong readings on a new unit.
- Field techs will naturally hot-swap Bolt between drones without ceremony. The device must handle this gracefully.
- **Decision: A hard reset button (long-press) is required for MVP.** This is considered a critical feature, not optional.

### LED Status Indicator
- Field techs need immediate visual feedback when plugging Bolt into a drone — especially in environments without network access.
- An LED status indicator (likely paired with reset button behavior) was confirmed as an MVP requirement.
- Design principle: **dummy-proof**. Soldiers and Marines will not read a manual.

### Connectivity Architecture
- Primary comms: LoRa backhaul to cloud (Storm network).
- Optional Bluetooth for local diagnostic access (ATAC connecting directly to device without cloud backhaul) — noted as a possibility, not confirmed for MVP.
- Optional additional sensors: GPS, environmental temperature, IMU — **not in base MVP**, available as add-ons or "Bolt Ultra" configuration.

### Product Strategy Pivot
- Original plan: fully custom-engineered per customer use case.
- **Current direction:** Define a small set of standard configurations (~5) that cover 99% of use cases, with the first pilot heavily influencing what those configs look like.
- Manufacturing target: **~20–40 units** for advanced field testing. Not a mass production run. Second build cycle (~500 units) will incorporate real customer requirements.
- Laura technology is accessible; baseboards are available. Manufacturing costs should be low enough to self-fund this first run.

### Competitive Reference — Walmart Meter (~$30)
- Team reviewed a low-cost commercial battery meter. Conclusion: functionally identical to the Victron shunt already in use — measures current, same fundamental approach.
- Claims ±1% accuracy on capacity/percentage readings.
- **Value:** Useful reference point and tear-down candidate. Not a threat; Bolt offers wireless, smaller form factor, and configurable design.

---

## 🎯 Use Cases In Scope (MVP)

| Scenario | Description |
|---|---|
| **Ukrainian Swarm** | Airdrop LoRa mesh extenders across frontline territory. Run drone swarm over covered area. Bolt on each drone reports back through mesh. |
| **Philippine Maritime** | Same concept with added complexity of maritime operations and potentially longer comms gaps. |
| **R3 Pilot (Next Week)** | Narrow scope: data centers + aerial drones only. No maritime yet. High-touch customer service focus. |

---

## ✅ Action Items

- [ ] **Order 2x battery meter (~$30 each)** — evaluate instantaneous vs. near-instantaneous SOC reading; consider tearing one down for reverse engineering
- [ ] **Order drone battery samples** — query ChatGPT for most common LiIon form factors for aerial drones 6"–3ft; get one of each; verify connector types (likely XT-series)
- [ ] **Order dynamic load tester (~$500)** — required to validate SOC accuracy claims and run repeatable charge/discharge profiles overnight; add to lab equipment order
- [ ] **Finalize lab equipment order list** — current estimate ~$1,000–$1,500 total; trim where possible; share revised list with team
- [ ] **Add reset button to Bolt MVP spec** — long-press hard reset for battery profile recalibration on swap; mark as critical
- [ ] **Add LED status indicator to Bolt MVP spec** — paired with reset; visual field feedback; no-config UX
- [ ] **Define max acceptable offline window** — decision needed: how long can Bolt be offline before backfill data causes a bandwidth/accuracy problem on the LoRa network?
- [ ] **Finalize Bolt requirements doc** — dump all notes into shared Google Drive folder; schedule review session with full stakeholder group
- [ ] **Scope R3 pilot meeting agenda** — narrow to data centers + aerial drones; resist expanding to maritime this cycle
- [ ] **Check in with Danny** — confirm what drone batteries / lab equipment we already have before ordering duplicates
- [ ] **Contact photo lab in Van Nuys** — confirm board turnaround capability for when a contract requires 40 units quickly

---

## 🔭 Future / Parking Lot

| Item | Notes |
|---|---|
| On-device SOC (coulomb counting) | Requires 100% baseline + continuous tracking; deprioritized for MVP; revisit once data exists |
| TI fuel gauge IC integration | 2-day charge/discharge diagnostic → upload to TI → AI assigns battery profile code → program into IC; promising but multi-week effort |
| Auto battery profile detection | Hypothesis: enough on-device data to classify battery profile without TI black box; worth exploring once data is available |
| "Bolt Ultra" configuration | Add GPS, IMU, temperature sensor, expanded storage; modular peripheral strategy |
| Mesh extender product | Solar-powered, always-upright airdrop unit with LoRa antenna; companion product to Bolt for swarm coverage |
| Distributed overnight lab testing | Network-attached test equipment running charge/discharge cycles autonomously; push data to AWS |
| USB port / additional I/O | Likely v2 requirement based on customer feedback |

---

## 📝 Open Questions

- What is the acceptable offline window for MVP? (Minutes? Hours?)
- Does Bolt need Bluetooth for local ATAC diagnostics in MVP, or is that v2?
- Can EOS accurately infer SOC from voltage + current alone, or does it need on-device coulomb counting data backfilled?
- What connector types will be required for the initial battery sample set? (Expected: XT30, XT60, XT90 — confirm)
- What does the LED state machine look like? (e.g., solid = connected, blinking = no network, red = error)
