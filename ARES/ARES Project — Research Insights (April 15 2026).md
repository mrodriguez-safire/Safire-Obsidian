---
title: ARES Project — Research Insights
date: 2026-04-15
author: Mario Rodriguez
tags:
  - ares
  - case-v2
  - insights
  - competitor-analysis
  - requirements
  - temperature
  - bb-2590
  - friday-deadline
type: research-note
status: active
project: ARES Case V2
sources:
  - "Notion: 3 ASOS MEETING (3/27/2026)"
  - "Google Drive: ARES Case Requirement Descoping"
  - "Google Drive: DIU PRISM Solution Brief"
  - "Goal Zero: Yeti 3000 Lithium product page"
related:
  - "[[Planning/ARES Case V2 — Requirements Structure]]"
  - "[[ARES/US-01 TACP Operator — Power and Charge]]"
  - "[[ARES/US-02 Field Operator — Carry and Deploy]]"
  - "[[ARES/US-03 TACP Operator — HMI and Operator Awareness]]"
  - "[[Meetings/Ares Descoping — Summary]]"
---

# ARES Project — Research Insights (April 15, 2026)

> **Purpose:** Capture key findings surfaced during a cross-source research pass (Notion, Google Drive, web) on April 15, 2026 — two days before the Requirements Lockdown sprint milestone. These insights have direct implications for Friday's working session with Captain Shaw.

---

## 1. ARES Case V1 — Confirmed Performance Data

**Source:** [ARES Case Requirement Descoping](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE) + Notion: 3 ASOS MEETING (3/27/2026)

| Parameter | Value |
|-----------|-------|
| Field test power draw | 1,695W (Starlink MOJO, computers, radios simultaneously) |
| Field test runtime | 2.7 hours |
| Implied usable capacity | **~4,576 Wh (~4.6 kWh)** (1,695 × 2.7) |
| Weight | **~150 lbs** |
| Runtime needed for 6-hr operation | 2–3 × V1 cases |

**Key takeaway:** V1 had substantial energy (~4.6 kWh) but was too heavy (150 lbs) and fell short of the 6-hour mission cycle. V2 targets 3.0 kWh with two packs — a step down in raw energy but with a dramatically better weight/portability profile. Multi-case deployment may still be the expected operational pattern for sustained 6-hour missions. **Confirm with Shaw on Friday.**

---

## 2. BB-2590 / BB-5590 — Operator Battery Standard (Gap Identified)

**Source:** Notion: 3 ASOS MEETING (3/27/2026)

Shaw explicitly requested a **BB-2590 adapter** (and potentially BB-5590) in the 3/27 meeting. This was not captured in the original user stories.

| Battery | Voltage | Capacity | Usage |
|---------|---------|----------|-------|
| BB-2590 | 15V | ~270 Wh | Standard TACP/SOCOM fielded battery — radios, NV, lasers |
| BB-5590 | 15V | ~540 Wh | High-capacity variant for heavier comms gear |

Both use SMBus data interface. COTS charging modules are available.

**Action taken:** US-01 user story updated to include BB-2590/BB-5590. REQ-CHG-005 added to requirements. Open question added for Friday to confirm scope/priority with Shaw.

---

## 3. Competitor Analysis — Goal Zero Yeti 3000 Lithium

**Source:** [Goal Zero product page](https://goalzero.com/products/goal-zero-yeti-3000-lithium-portable-power-station-with-wifi) | Referenced in Notion: ARES Contract Mod Discussion (Jan 30, 2026) — Dana Teague named the **Yeti 1500x** as primary COTS competitor at ~$4k.

### Yeti 3000 Lithium Specs

| Parameter      | Yeti 3000 Lithium                     |
| -------------- | ------------------------------------- |
| Energy         | 3,075 Wh (~3.1 kWh)                   |
| Weight         | 68.6 lbs (bare) / ~77.5 lbs with cart |
| AC Output      | 1,500W continuous / 3,000W surge      |
| USB-C PD       | 60W                                   |
| Operating Temp | 0°C to 40°C                           |
| Price          | $2,999.95 (discontinued)              |
| Wheels         | Yes (included cart)                   |

### ARES V2 vs. Yeti 3000 — Competitive Scorecard

| Category | Yeti 3000 | ARES V2 | Winner |
|----------|-----------|---------|--------|
| Energy | 3.1 kWh | ≥3.0 kWh | ~Tie |
| AC Continuous | 1,500W | ≥2,000W | **ARES** |
| USB-C PD | 60W | 240W (×2) | **ARES** |
| Cold Weather | 0°C floor | -40°C to -60°C | **ARES** |
| Military interfaces | None | NW, BB-2590, 28VDC | **ARES** |
| EMCON / Blackout | None | Yes (hardware) | **ARES** |
| Hot swap packs | No | Yes | **ARES** |
| Weight (bare) | 68.6 lbs | TBD — V1 was 150 lbs | **Yeti** (currently) |
| Surge output | 3,000W | TBD | Open |

**Key vulnerability:** Weight. V1 was 150 lbs vs Yeti's 68.6 lbs. V2 must close this gap significantly. Shaw's complaint about V1 was directly about portability vs. EcoFlow/commercial alternatives. **Target system weight (with 2 packs installed) needs to be set and locked.**

---

## 4. Temperature Requirement — Source Attribution Gap

**Sources:** [DIU PRISM Solution Brief](https://docs.google.com/document/d/1pN3hl1o-snDsdUR1vXi4UCb1F-NbLgYvnXM0XkxHRl0) · [ARES Case Requirement Descoping](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE)

### What the documents say

| Source                          | Temperature Claim                                      | Date          | Status                            |
| ------------------------------- | ------------------------------------------------------ | ------------- | --------------------------------- |
| DIU PRISM Solution Brief        | -60°C to 60°C operating                                | Mar 15, 2026  | **Safire-authored marketing doc** |
| ARES Case Requirement Descoping | "Temperature operating range?" listed as open/descoped | Apr 3–6, 2026 | **Unresolved**                    |
| 3 ASOS MEETING (3/27/2026)      | No temperature mentioned by Shaw                       | Mar 27, 2026  | **Not customer-stated**           |

### What Shaw would realistically expect

Based on 3rd ASOS stated operating theaters (North America, Japan, Korea, Singapore, Taiwan, Philippines):

| Theater                           | Realistic Cold Temp             |
| --------------------------------- | ------------------------------- |
| Korea (DMZ / winter ops)          | -15°C to -30°C                  |
| Japan (Hokkaido / northern)       | -10°C to -20°C                  |
| North America (Alaska exercises)  | -30°C to -45°C                  |
| MIL-STD-810H "Worldwide" standard | -46°C operating / -51°C storage |

### Assessment

- **-60°C is Safire's own marketing claim** — not grounded in a Shaw conversation or contract clause found to date.
- **Shaw's realistic operational floor is likely -20°C to -40°C** based on stated theaters.
- **MIL-STD-810H (-46°C operating)** is a defensible engineering target if formal certification is expected.
- The -60°C spec drives significant engineering cost (heater mass, thermal insulation, testing).

> [!warning] Open Question for Friday
> Ask Shaw directly: *"What is the coldest environment you expect to operate in?"* This is a 30-second question that could significantly affect thermal design scope. Do not assume -60°C without customer confirmation.

---

## 5. Friday Open Questions Summary (Additions from This Research)

These are new items not previously on the list, surfaced from this research pass:

- [ ] **BB-2590/BB-5590 adapter** — Is this in scope for April 30 delivery? Must or Should?
- [ ] **Mission cycle duration** — Single V2 case target runtime? Or is multi-case rotation the expected pattern?
- [ ] **Temperature floor** — What is the coldest expected operating environment? (Do not assume -60°C without Shaw confirmation)
- [ ] **Target system weight** — What is the maximum acceptable weight with two packs installed for Shaw's team?
- [ ] **Surge output** — What peak/surge AC output is needed? (Yeti does 3,000W surge; ARES V2 TBD)

---

## 6. Source Index

| Document | Location | Key Data |
|----------|----------|----------|
| 3 ASOS MEETING (3/27/2026) | Notion | V1 runtime, BB-2590 request, operating theaters, weight complaint |
| ARES Case Requirement Descoping | Google Drive | V1 capacity (~4.6 kWh), V1 weight (150 lbs), temperature listed as open |
| DIU PRISM Solution Brief | Google Drive | -60°C operating temp (Safire-authored), system architecture specs |
| Goal Zero Yeti 3000 Lithium | goalzero.com | 3.1 kWh, 68.6 lbs, 1,500W/3,000W surge, 0°C floor, $2,999 |
| ARES Contract Mod Discussion | Notion | Yeti 1500x named as COTS competitor by Dana Teague |
# Friday Open Questions Summary (Additions from This Research)

---

## Updates — April 16, 2026

> [!warning] Yeti Reference Discrepancy
> This note's Section 3 compares ARES V2 against the **Yeti 3000** — which is the right product for energy/form-factor comparison (3 kWh target). However, the intro attributes the COTS competitor reference to Dana Teague — Dana actually cited the **Yeti 1500x** (~1.5 kWh, 45.6 lbs) in the Jan 30 call. Captain Shaw linked the **Yeti 3000** as a mobility reference in the 3/27 meeting. These are different products from different people. Confirmed via: [Notion: ARES Contract Mod Discussion (Jan 30)](https://www.notion.so/2f802bfd40aa8041bbacd357681e98c2) and [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d).

> [!info] Temperature — Internal Design Goal Updated
> In the Apr 16 requirements alignment meeting (Danny, Liz, Justin, Mario), the team **converged on ~-40°C as the internal design goal** with heaters, based on Shaw's stated operating theaters and MIL-STD-810H. The -60°C figure from the DIU PRISM Solution Brief remains a Safire marketing target — not customer-confirmed. The open question for Friday (ask Shaw directly) remains unchanged. Source: [[Meetings/2026-04-16T12-50-ARES-requirements-talk]].

