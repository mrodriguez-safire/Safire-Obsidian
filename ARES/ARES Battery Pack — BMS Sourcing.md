---
title: ARES Battery Pack — BMS Sourcing
date: 2026-04-16
author: Mario Rodriguez
tags:
  - ares
  - bms
  - sourcing
  - compliance
  - hardware
  - prototype
type: engineering-note
status: active
project: ARES Battery Pack
sources:
  - "Lab discovery: DALY BMS units (previous battery team)"
  - "Google Drive: Compliance —
    https://docs.google.com/document/d/1ydxH7qy9_IVVnT33qraeCzRWWiYuXJ533y_yks1\
    cqxA/edit"
related:
  - "[[ARES/ARES Project — Research Insights (April 15 2026)]]"
  - "[[Daily Notes/2026-04-15]]"
  - "[[Projects/NHR Battery Test Setup/00 - Hub]]"
  - "[[Projects/NHR Battery Test Setup/ComBat Util and BMS CAN Notes]]"
---

# ARES Battery Pack — BMS Sourcing

> **Purpose:** Document the COTS BMS candidate selection process for the ARES Battery Pack prototype (14s6p Li-Ion, 50.4V nominal, 120A continuous / 300A peak). Cross-referenced against contract compliance requirements identified in the [Compliance document](https://docs.google.com/document/d/1ydxH7qy9_IVVnT33qraeCzRWWiYuXJ533y_yks1cqxA/edit).

---

## Pack Electrical Requirements

| Parameter | Value | Notes |
|-----------|-------|-------|
| Cell configuration | 14s6p Li-Ion | |
| Nominal voltage | 50.4 VDC | 14 × 3.6V |
| Max charge voltage | 58.8 VDC | 14 × 4.2V |
| Min cutoff voltage | ~42.0 VDC | 14 × 3.0V |
| Energy | ~1.5–1.91 kWh | Cell-dependent |
| **Continuous discharge** | **120A** | **~6 kW throughput** |
| **Peak discharge** | **300A** | **~15 kW — handled by external SSR, not BMS FETs** |
| Switching topology | 100% Solid-State Relay | No mechanical contactors |
| Inter-pack comms | CAN-FD | CAN 2.0B acceptable for prototype |

**BMS target rating:** ≥150A continuous on 14S Li-Ion with CAN interface and pre-charge support.

---

## Architecture Note — BMS vs. SSR Roles

The 300A peak spec is **not** a BMS sizing requirement. The ARES pack uses a full SSR (solid-state relay) switching topology on the main discharge path. The correct split is:

- **BMS:** Cell monitoring, protection logic, balancing, pre-charge, comms (CAN) — sees 120A continuous
- **SSR array:** Main high-current switching path — handles 300A peak under BMS enable/disable control
- **Shunt + fuse:** Overcurrent protection on main bus

This means a 150–200A rated COTS BMS is appropriate. Do not over-specify the BMS to 300A — that drives cost, form factor, and sourcing complexity unnecessarily.

---

## COTS Candidate Comparison

| | DALY Smart BMS 14S 150A | JK BMS PB2A16S20P | Orion Jr. 2 |
|---|---|---|---|
| **Cell support** | 14S Li-Ion (fixed) | 7–16S configurable | 1–16S |
| **Continuous current** | 150A | 200A | External sensor (up to 1000A+) |
| **CAN** | CAN 2.0B + RS485 + BT | CAN 2.0B + RS485 + BT | CAN 2.0B (native) |
| **Pre-charge** | Yes | Yes | Yes (configurable) |
| **Balancing** | Passive | 2A active | Passive |
| **Form factor** | 164 × 66 × 21 mm | Similar | Compact PCB |
| **Availability** | Amazon (1–2 days) | Amazon (1–2 days) | US EV suppliers (2–3 days) |
| **Price (approx.)** | ~$80–120 | ~$80–150 | ~$280–320 |
| **Manufacturer country** | 🇨🇳 China (Shenzhen) | 🇨🇳 China (Chengdu) | 🇺🇸 USA (Tennessee) |
| **Lab units on hand** | ✅ Yes (previous team) | ❌ No | ❌ No |

---

## ⚠️ Compliance Flag — Sourcing Prohibitions

> [!warning] PRC Sourcing Restriction — Read Before Ordering
> The ARES OTA contract compliance document ([link](https://docs.google.com/document/d/1ydxH7qy9_IVVnT33qraeCzRWWiYuXJ533y_yks1cqxA/edit)) includes **Article XIV** — a Section 889-style supply chain prohibition. The relevant language:
>
> *"Prohibited sources: Huawei, ZTE, and any subsidiary/affiliate; **any entity owned/controlled by the PRC or Russia**."*
>
> **DALY Electronics Co., Ltd.** (Shenzhen, China) and **Chengdu Jikong Technology Co., Ltd.** (JK BMS, Chengdu, China) are both PRC-domiciled entities. Under a strict reading of Article XIV, **neither should be incorporated into a contract deliverable.**
>
> **Required action before using DALY or JK BMS in any deliverable:** Get written guidance from Danny (program lead) and Darren (program owner) on whether prototype bench use only is permissible, and confirm the deliverable product path must use a compliant source.

### Additional Compliance Considerations from the Compliance Doc

| Article | Requirement | Impact on BMS Sourcing |
|---------|-------------|----------------------|
| **Article XIV** (Section 889-style) | No PRC/Russia-controlled entities in deliverable systems | DALY and JK BMS likely prohibited in final product |
| **Article VII.H** (Preference for American Industry) | Products embodying subject inventions must be manufactured substantially in the US | Further supports a US-made BMS for the production path |
| **Article XVII** (ITAR/EAR) | Full ITAR (22 CFR 120-130) and EAR (15 CFR 730-774) compliance; flow-down to subcontracts | Chinese-sourced BMS in a military energy system warrants a legal review pass |
| **MIL-STD-882E** (Safety) | Safety-critical components must be identified and verified | BMS is safety-critical — must be on the safety-critical component list |
| **UN 38.3** (Phase IV) | Transportation safety certification for all cells and prototypes | BMS must support UN 38.3 test regime (not block it) |

---

## Recommendation

### Prototype / Bench Validation
Use the **DALY 14S 150A units already in the lab** for early bench work — wiring validation, pre-charge testing, CAN integration with firmware, cell monitoring bring-up. This is low-risk for lab use and gets hardware moving immediately.

**Conditions:**
- [ ] Liz approves board condition before anything is powered
- [ ] Explicitly document these units as "prototype / lab only" — not deliverable hardware
- [ ] Get Danny/Darren sign-off on using PRC-sourced components in a bench prototype context
- [ ] Check model variant on each board — confirm CAN vs RS485-only, and common vs. separate port

### Deliverable / Production Path
**Orion Jr. 2 BMS (Ewert Energy Systems, Collierville, TN)** is the compliant path:
- US-manufactured — satisfies Article XIV and Article VII.H
- Designed for external FET/SSR switching — matches the ARES SSR topology directly
- CAN 2.0B native — no custom configuration required
- Current sensor supports 1000A+ — can monitor the full 300A peak on the main bus
- Order now to have it on the bench before the May 2026 exercise

---

## Open Items

- [ ] Confirm with Danny/Darren: is bench prototype use of DALY/JK BMS permissible under the OTA?
- [ ] Inspect DALY lab units — count, damage check, model variant (CAN vs RS485-only)
- [ ] Check lab for prior team artifacts: wiring diagrams, test notes, partial assemblies
- [ ] Order Orion Jr. 2 as the deliverable-path BMS candidate
- [ ] Add BMS to safety-critical component list (MIL-STD-882E compliance)
- [ ] Confirm pre-charge circuit design for 14s6p capacitive load
- [ ] Close "COTS BMS candidate" open item in requirements doc after board inspection

---

## Source Index

| Document | Location | Key Data |
|----------|----------|----------|
| Contract Compliance | [Google Drive](https://docs.google.com/document/d/1ydxH7qy9_IVVnT33qraeCzRWWiYuXJ533y_yks1cqxA/edit) | Article XIV (PRC prohibition), Article VII.H (US manufacturing preference), ITAR/EAR, MIL-STD-882E |
| ARES Pack Specs | Project memory / team agreement | 14s6p, 50.4V, 120A / 300A, SSR topology, CAN-FD |
| Lab Discovery | Daily note [[Daily Notes/2026-04-15]] | DALY 14S 150A units on hand from previous battery team |
| Orion Jr. 2 | [orionbms.com](https://www.orionbms.com/products/orion-bms-jr/) | US-made, CAN 2.0B, 1–16S, external FET/SSR architecture |
| DALY Smart BMS | [Amazon](https://www.amazon.com/dp/B0B9GZTBG2) | 14S 150A, CAN+RS485+BT, 164×66×21mm, ~$100 |
| JK BMS PB2A16S20P | [Amazon](https://www.amazon.com/dp/B0DDQ1JFQ9) | 7–16S, 200A, 2A active balance, CAN+RS485+BT |
# Open Items

---

## Lab test infrastructure (NHR 9200)

Safire's pack-level bench testing uses **NHR 9200 cyclers** + **CAN/BMS** integration separate from ARES prototype BMS selection above.

- [[Projects/NHR Battery Test Setup/00 - Hub|NHR Battery Test Setup — Hub]]
- [[Projects/NHR Battery Test Setup/ComBat Util and BMS CAN Notes]] — CAN protocol RE for closed-loop tests
- [[Projects/NHR Battery Test Setup/Network Ethernet and CAN]] — Orion BMS CAN 2.0B integration path

ARES deliverable BMS (Orion Jr. 2) CAN requirements align with lab CAN rack setup documented in the NHR project.
