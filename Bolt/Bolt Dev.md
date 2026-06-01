---
title: Bolt Dev
date: 2026-04-02
type: roadmap
status: active
project: Bolt
tags:
  - bolt
  - roadmap
  - product
  - research
related:
  - "[[Bolt Hardware - Meeting Notes & Action Items]]"
  - "[[US-02 Squadron Commander]]"
---

# Bolt Dev

**Purpose:** Single place for the **product development roadmap** for Bolt — what to build, in what order, and what is explicitly out of scope for now. Other notes (especially ad-hoc research) should **link back here** with `[[Bolt Dev]]` so context stays tied to shipping the product, not to endless exploration.

**Research rule of thumb:** Useful technologies are infinite; focus is not. When something interesting shows up, capture it in a **dedicated research note** (tag it `bolt-research` or link from the index below), spend a **bounded** amount of time on it, then return to the active roadmap phase. This note is the anchor — if research does not change a roadmap decision, file it and move on.

---

## North star

Bolt is a **plug-in hardware device** on a drone (or other powered asset) that sends **power telemetry** (voltage + current for MVP) to **EOS** over the **LoRa / Storm** path, with **zero-config** field behavior: LED feedback, **long-press reset** on battery swap (no carried-over battery profile), and offline buffering / backfill within a defined window. See [[Bolt Hardware - Meeting Notes & Action Items]] for decisions and open questions; [[US-02 Squadron Commander]] for downstream operator/commander expectations.

---

## Roadmap (overarching)

Phases are sequential enough to guide focus; some work can overlap once requirements are stable.

| Phase                           | Goal                                               | Exit criteria (examples)                                                                                                                           |
| ------------------------------- | -------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------- |
| **1 — Requirements & MVP spec** | Frozen scope for first shippable Bolt              | Written spec: electrical interfaces, LED/reset behavior, payload format, offline buffer policy, EOS contract; stakeholder review scheduled or done |
| **2 — Architecture & BOM**      | One coherent hardware + firmware architecture      | MCU/radio choice locked, sensing path defined, connector strategy for pilot battery set, cost target aligned with ~20–40 unit build                |
| **3 — Bring-up & telemetry**    | Device measures truthfully and speaks the protocol | Calibrated V/I, JSON packets on target size, join/backfill behavior testable on the bench                                                          |
| **4 — Integration**             | End-to-end path to EOS                             | Storm/LoRa path exercised with realistic dropouts; EOS displays correct enough for pilot feedback                                                  |
| **5 — Field pilot**             | Real operators, real constraints                   | Pilot plan executed (e.g. R3 / defined scenario); issues triaged into next revision vs. parking lot                                                |
| **6 — Revision & scale prep**   | Incorporate learnings                              | Updated BOM, DFM notes, path toward larger build (e.g. ~500) without re-opening MVP scope casually                                                 |

**Parking lot (not roadmap until promoted):** On-device SOC, TI fuel gauge flow, auto battery profile detection, Bluetooth ATAC diagnostics, Bolt Ultra (GPS/IMU/temp), mesh extender product — per [[Bolt Hardware - Meeting Notes & Action Items]].

---

## Active focus

*Update this line when priorities shift (one short sentence).*

- *TBD — set when you resume development (e.g. “Phase 1: finalize MVP spec + offline window decision”).*

---

## Related vault notes

- [[Bolt Hardware - Meeting Notes & Action Items]] — decisions, action items, parking lot
- [[US-02 Squadron Commander]] — commander-facing story and FR context
- [[SOC Onboarding - Jasmine]] — BOLT vs STORM vs cell-layer framing (telemetry architecture)

---

## Research index (optional dabbles)

*Link new notes here when you create them. Each research note should start or end with a line like: `Hub: [[Bolt Dev]]`.*

| Topic | Note | Status |
|-------|------|--------|
| ExpressLRS (RC link, LoRa telemetry patterns) | [[Bolt — ExpressLRS]] | skimmed |

---

## Changelog

- **2026-04-02** — Note created as roadmap + research hub.
