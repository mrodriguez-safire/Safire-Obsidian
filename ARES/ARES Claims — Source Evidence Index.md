---
title: ARES Claims — Source Evidence Index
date: 2026-04-16
author: Mario Rodriguez
tags:
  - ares
  - case-v2
  - requirements
  - source-evidence
  - friday-prep
type: reference
status: active
project: ARES Case V2
---

# ARES Claims — Source Evidence Index

> **Purpose:** Map every material claim in the ARES Case V2 requirements, research, and design notes to a verifiable source. Created April 16, 2026 ahead of the Requirements Lockdown session (April 17). Use this document to back up any claim made in Friday's working session.
>
> **Sources searched:** Notion, Google Drive, Slack, Linear, Obsidian meeting transcripts.

---

## Legend

| Tag | Meaning |
|-----|---------|
| ✅ Customer-confirmed | Shaw or 3rd ASOS said it directly |
| 🔵 Internally agreed | Confirmed in internal meeting; not yet validated with Shaw in writing |
| ⚠️ Safire-authored | Appears only in Safire-written marketing/proposal docs — not a Shaw statement |
| ❌ Descoped | Explicitly removed from scope |
| ❓ Unconfirmed | No source found — needs Shaw on Friday |

---

## 1. Customer-Stated Requirements — Confirmed

These claims trace directly to Shaw or 3rd ASOS in a recorded meeting.

---

### 1.1 V1 Field Performance (Baseline)

| Claim | Source | Quote / Evidence |
|-------|--------|-----------------|
| V1 drew 1,695W in field — Starlink, MOJO, computers, radios simultaneously | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) + [Google Drive: ARES Case Requirement Descoping](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE) | "Adequate power, 1695W — Starlink, MOJO, computers, radios" |
| V1 lasted 2.7 hours in full configuration | ✅ Same sources above | "Lasted 2.7 hrs in full configuration" |
| V1 weighed ~150 lbs — flagged as too heavy | ✅ [Google Drive: ARES Case Requirement Descoping](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE) | "the current prototype weight of approximately 150 lbs was noted as heavier than ideal for air transport and rapid movement" |
| For 6-hour operation, 2–3 ARES Case V1 would be required | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "For 6 hours of operation, 2 or 3 ARES Case V1 would be required" |
| V1 larger and heavier than EcoFlow — portability complaint | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "Larger and heavier than EcoFlow" |
| V1 face switches caused accidental shutdowns | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) + [ARES Case Requirement Descoping](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE) | "face control switches were easily accessible and prone to accidental activation causing system to shut down unexpectedly multiple times" |

---

### 1.2 V2 Requirements — Customer-Stated

| Claim | Source | Quote / Evidence |
|-------|--------|-----------------|
| 2 packs per case, 3 kWh total energy target | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "Energy: 3kWh, 2 packs per case" |
| 1.5 kWh per pack | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa98d6e8df3ff0585d) + [DIU PRISM Solution Brief](https://docs.google.com/document/d/1pN3hl1o-snDsdUR1vXi4UCb1F-NbLgYvnXM0XkxHRl0) | "1.5 kWh / pack" |
| Pack weight target ~20 lbs each (~50 lb total case) | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "50 lb target, 2-20lb battery packs" |
| USB-C PD output required | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) + [ARES Case Requirement Descoping](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE) | "USB C PD"; "2X USB-C PD (240W)" in V2 CONOP requirements |
| Nett Warrior connection | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "Nettwarrior connection" |
| Wheels and carrying handles (Goal Zero Yeti 3000 as form factor reference) | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "Goal zero — Wheels, Carrying handles" with [Yeti 3000 link](https://goalzero.com/products/goal-zero-yeti-3000-lithium-portable-power-station-with-wifi) provided by Shaw |
| Multi-voltage DC input: 12V / 24V vehicle | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "Expectation is for multi voltage DC in (12 / 24 VDC)" |
| NATO connection for charging | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "NATO connection for charging" |
| Wide-range AC input (global: 90–240V, 50/60Hz) | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "International power systems: 50/60 90-240" |
| Hot-swappable packs requested as key capability | ✅ [Google Drive: ARES Case Requirement Descoping](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE) | "fully hot-swappable interoperable battery packs that could be swapped at will, which they viewed as a key capability for extending mission duration" |
| Hard switches preferred (not virtual/soft controls) | ✅ [Google Drive: ARES Case Requirement Descoping](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE) | "hard switches rather than virtual controls" |
| BB-2590 adapter requested by Shaw | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "Would like BB-2590 adapter and ?BB-5590?" |
| ARES Case V2 quantity: at least 1 working case + at least 4 packs | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "At least 1 working of ares case v2; At least 4 ares packs" |
| HMI with SOC display | ✅ [Google Drive: ARES Case Requirement Descoping](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE) | "Human-Machine Interface (HMI) with SOC display" in V2 CONOP requirements |
| 3rd ASOS operating theaters: N. America, Japan, Korea, Singapore, Taiwan, Philippines | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "Operate majority of the time in North america or asia — Japan, China, Korea, Singapore, Taiwan, Philippines" |
| Pack fits PRC-117 space claim (radio pouch compatible) | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "PRC-117 space claim (width and height is most important); Fit within radio pouches of ruck sacks such as MOLLE II and/or MALICE" |
| Solar / MPPT charging input desired | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | "Solar charger / mppt" listed as capability request |

---

### 1.3 COTS Competitor Context

| Claim | Source | Quote / Evidence |
|-------|--------|-----------------|
| Goal Zero Yeti 3000 referenced by Shaw as form factor / mobility benchmark | ✅ [Notion: 3 ASOS MEETING (3/27/2026)](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | Shaw linked the Yeti 3000 directly in meeting notes under "Goal zero — Wheels, Carrying handles" |
| Yeti 1500x named as primary COTS competitor by Dana Teague (AFRL) | ✅ [Notion: ARES Contract Mod Discussion (Jan 30, 2026)](https://www.notion.so/2f802bfd40aa8041bbacd357681e98c2) | "1.5 Kw range is the Yeti 1500x is the main COTS competitor" — Dana Teague, Jan 30 call |

> [!warning] Yeti Reference Discrepancy
> **Dana Teague (Jan 30)** cited the **Yeti 1500x** (~1.5 kWh, 45.6 lbs, $2,000W AC) as the COTS competitor.
> **Captain Shaw (Mar 27)** linked the **Yeti 3000** (~3.1 kWh, 68.6 lbs, 1,500W AC) as a form factor and mobility reference.
> These are different products with different specs. When making competitive comparisons, be precise about which one you're referencing and who cited it.

---

## 2. Internally Agreed — Meeting Record (Not Yet Shaw-Confirmed in Writing)

These claims are backed by internal Safire meeting transcripts (Obsidian). They represent team alignment but have not been formally confirmed with the customer.

| Claim | Source | Notes |
|-------|--------|-------|
| Hot swap definition: brief output blip acceptable; true UPS-grade ride-through NOT required | 🔵 [[Meetings/Ares Descoping — Summary]] | Team agreement, not yet confirmed with Shaw in writing — flagged for Friday |
| COTS CAN BMS preferred over custom BMS | 🔵 [[Meetings/Ares Descoping — Summary]] | Descoping decision; removes significant custom electronics load |
| E-paper display preferred for blackout/low-light (not LCD, not segment LEDs) | 🔵 [[Meetings/Ares Descoping — Summary]] + [[Meetings/2026-04-15T16-50-ARESV2-ProjectRequirements]] | E-paper chosen for zero-power SoC persistence and blackout compatibility |
| NEMA 5-20 AC outlet (not 5-15) | 🔵 [[Meetings/2026-04-15T16-50-ARESV2-ProjectRequirements]] | Decided in Apr 15 session; aligns with descoping doc "NEMA 520" |
| CAN-FD for inter-pack comms; case coordinator as master | 🔵 [[Meetings/Ares Descoping — Summary]] + [[Meetings/2026-04-16T12-50-ARES-requirements-talk]] | Consistent with ARES Pack architecture; CAN chosen for noise tolerance |
| Slot addressing via hardware ID (connector pin encoding) | 🔵 [[Meetings/2026-04-16T12-50-ARES-requirements-talk]] | "TBD" in requirements doc — team leaning toward hardware approach |
| Pack-to-case connector: NOT blind-mate | 🔵 [[Meetings/2026-04-16T12-50-ARES-requirements-talk]] | "agreed blind-mate is unnecessarily difficult for this program" |
| MPPT inside case: descoped — use generic DC input instead | 🔵 [[Meetings/2026-04-16T12-50-ARES-requirements-talk]] | Customer MPPT output plugs into case via generic DC port |
| Temperature design goal: ~-40°C (not -60°C) | 🔵 [[Meetings/2026-04-16T12-50-ARES-requirements-talk]] | "team converged on a design goal around −40°C" — Shaw's realistic theaters support this |
| Blackout / Night Watch mode: single hard switch kills all illumination | 🔵 [[Meetings/2026-04-15T16-50-ARESV2-ProjectRequirements]] | E-paper retains state at zero power; no firmware dependency for basic blackout |
| EMCON: hardware kill switch on BLE (same pattern as ARES Pack) | 🔵 [[Meetings/Ares Descoping — Summary]] | Software BLE disable not acceptable for EMCON |
| No per-port AC breakouts — one switch for all AC outputs | 🔵 [[Meetings/2026-04-15T16-50-ARESV2-ProjectRequirements]] | "Use one switch for all AC outputs" |
| Interior interactive display with non-touch navigation (scroll wheel / trackball) | 🔵 [[Meetings/2026-04-16T12-50-ARES-requirements-talk]] | Touchscreen unpopular in cold/gloves environment |
| PTC heater elements for Arctic ops, thermostat-controlled, powered from cell stack | 🔵 [[Meetings/Ares Descoping — Summary]] | Cold/Arctic scenario requires heating in both case and pack |
| User-selectable charging modes (cascade vs. simultaneous) via interior UI | 🔵 [[Meetings/2026-04-15T16-50-ARESV2-ProjectRequirements]] | Reasonable to configure; not hard-wired |

---

## 3. Safire-Authored / Marketing Claims — NOT Customer-Confirmed

> [!warning] Use With Caution
> These claims appear in Safire-authored documents (proposals, marketing, solution briefs) but have **not been stated by Shaw** or confirmed in a customer meeting. Do not present these as customer requirements without attribution.

| Claim | Source | Risk |
|-------|--------|------|
| Operating temperature: -60°C to 60°C | ⚠️ [DIU PRISM Solution Brief (Mar 15, 2026)](https://docs.google.com/document/d/1pN3hl1o-snDsdUR1vXi4UCb1F-NbLgYvnXM0XkxHRl0) — Safire-authored | Shaw's theaters suggest -20°C to -40°C is realistic; -60°C is a marketing target not grounded in a Shaw conversation. Internal team now aligned on -40°C design goal. |
| Storage temperature: -60°C to 88°C | ⚠️ [DIU PRISM Solution Brief (Mar 15, 2026)](https://docs.google.com/document/d/1pN3hl1o-snDsdUR1vXi4UCb1F-NbLgYvnXM0XkxHRl0) | Same as above — no customer source |
| "Arctic Operational Resilience" language | ⚠️ [DIU PRISM Solution Brief (Mar 15, 2026)](https://docs.google.com/document/d/1pN3hl1o-snDsdUR1vXi4UCb1F-NbLgYvnXM0XkxHRl0) | "Internal heaters (powered by the cell stack) create a warm micro-climate within the case, enabling operation down to −60°C" — Safire marketing language |
| ARES Case user story: "compact, low-signature, civilian-plausible for commercial air travel" | ⚠️ [Google Drive: ARES Architecture CONOP](https://docs.google.com/document/d/1fC3zgq_m0ZLectuoVEIIm2yL5Sl6YsVE-L3Lu567MW0) | This user story was **explicitly descoped** as not a real program constraint. See warning in [[Planning/ARES Case V2 — Requirements Structure]]. Replacement user stories (US-01/02/03) grounded in 3rd ASOS field reality. |
| Discharge capacity: up to 360A | ⚠️ [DIU PRISM Solution Brief](https://docs.google.com/document/d/1pN3hl1o-snDsdUR1vXi4UCb1F-NbLgYvnXM0XkxHRl0) | Likely refers to multi-pack array, not single pack. Single pack is 120A continuous / 300A peak handled by external SSR. |
| Power output: up to 15 kW AC | ⚠️ [DIU PRISM Solution Brief](https://docs.google.com/document/d/1pN3hl1o-snDsdUR1vXi4UCb1F-NbLgYvnXM0XkxHRl0) | Multi-unit configuration figure; not single case spec |
| $11M raised, $15M Series A, $8.3M 2025 revenue | ⚠️ [DIU PRISM Solution Brief](https://docs.google.com/document/d/1pN3hl1o-snDsdUR1vXi4UCb1F-NbLgYvnXM0XkxHRl0) | Company viability section — correct as of Mar 2026 brief but verify before reusing |

---

## 4. Descoped Items — Confirmed

These were formally removed from scope. Sources confirm the descoping.

| Item | Descoped In | Source |
|------|-------------|--------|
| Commercial carry-on form factor (target 50 lbs, fits overhead bin) | ❌ [Google Drive: ARES Case Requirement Descoping](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE) | Struck through in the document |
| User-configurable series stacking of packs | ❌ [[Meetings/Ares Descoping — Summary]] | "Not a stated customer requirement; removes significant custom BMS / electronics load" |
| Custom BMS (in-house design) | ❌ [[Meetings/Ares Descoping — Summary]] | "buy/configure COTS CAN BMS preferred" |
| MPPT controller inside the case | ❌ [[Meetings/2026-04-16T12-50-ARES-requirements-talk]] | "generic DC input is the path to cover NATO-style vehicle charging and external MPPT use cases" |
| Blind-mate pack-to-case connector | ❌ [[Meetings/2026-04-16T12-50-ARES-requirements-talk]] | "agreed blind-mate is unnecessarily difficult for this program" |
| PoE output on case | ❌ [[Meetings/2026-04-15T16-50-ARESV2-ProjectRequirements]] | "drop PoE from the case requirements as discussed (no contract driver; no signal story)" |
| Radio connector (dedicated radio power port in original CONOP) | ❌ [Google Drive: ARES Case Requirement Descoping](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE) | Struck through in document |
| Cigarette lighter / alligator clip charging (replaced by adapter kit) | ❌ [Google Drive: ARES Case Requirement Descoping](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE) | Struck through; replaced by "wide range AC input, adapters for foreign connection" |
| EOS integration (for Case V2 delivery) | ❌ [[Planning/ARES Case V2 — Requirements Structure]] | "EOS integration is not in scope for this iteration. Case shall function fully standalone without EOS connectivity." |
| SLTV delivery (3 units) — replaced by 3x ARES Cases | ❌ [Notion: ARES Contract Mod Discussion (Jan 30, 2026)](https://www.notion.so/2f802bfd40aa8041bbacd357681e98c2) | Dana Teague agreed to swap 3x SLTV for 3x ARES Cases + packs. Shaw to confirm in writing. |

---

## 5. Open / Unconfirmed — Needs Shaw on Friday

These are items in the requirements doc with no confirmed customer source. They must be resolved in Friday's session.

| Item                                                                                       | Status            | Notes                                                                                        |
| ------------------------------------------------------------------------------------------ | ----------------- | -------------------------------------------------------------------------------------------- |
| Hot-swap maximum output interruption (ms)                                                  | ❓ Needs Shaw      | Team internal target <500ms; Shaw hasn't confirmed tolerance                                 |
| IP rating (IP65? IP67?)                                                                    | ❓ Needs Shaw      | Listed as "Descoped?" in ARES Case Requirement Descoping — needs a real answer               |
| Temperature floor (what is coldest expected operating environment?)                        | ❓ Needs Shaw      | Internal alignment on -40°C design goal; but Shaw has not been asked directly                |
| BB-2590 / BB-5590 adapter scope and priority for April 30                                  | ❓ Needs Shaw      | Shaw requested it in 3/27 meeting; not yet in locked requirements with priority              |
| USB-C port count (is 2 sufficient?) and per-port power split behavior                      | ❓ Needs Shaw      | Shaw asked for USB-C; count and split TBD                                                    |
| Adapter/cable kit approach vs. built-in multi-input connector                              | ❓ Needs Shaw      | Internal decision leans toward adapter kit; needs customer confirmation                      |
| Inverter power: 2kW continuous vs. 3kW; peak surge requirement                             | ❓ Needs Shaw      | PRISM Brief says "up to 15 kW AC" (array); single case inverter size not confirmed           |
| Max system weight with 2 packs installed                                                   | ❓ Needs Shaw      | V1 was 150 lbs (too heavy); no V2 target set by Shaw                                         |
| Mission cycle target runtime (single case) or is multi-case rotation the expected pattern? | ❓ Needs Shaw      | V1 lasted 2.7h at 1,695W; 6h mission needs 2–3 cases; V2 target unclear                      |
| OTA update path (USB, BLE when not in EMCON, tethered only?)                               | ❓ Needs Shaw      | Engineering TBD                                                                              |
| Arctic heat-up time requirement at -60°C (or confirmed floor)                              | ❓ Needs Shaw      | Heater design needs a warm-up time spec or confirmation that cold-soak startup is acceptable |
| EMCON scope: does it kill only BLE or also CAN?                                            | ❓ Internal + Shaw | CAN is internal to case; team leaning BLE-only; confirm with Shaw                            |

---

## 6. Compliance — Confirmed

| Claim | Source | Key Requirement |
|-------|--------|----------------|
| PRC/Russia-sourced components prohibited in deliverables (Article XIV) | ✅ [Google Drive: Compliance doc](https://docs.google.com/document/d/1ydxH7qy9_IVVnT33qraeCzRWWiYuXJ533y_yks1cqxA/edit) | "Prohibited sources: Huawei, ZTE, any entity owned/controlled by the PRC or Russia" — DALY and JK BMS are both PRC-domiciled |
| US manufacturing preference for deliverables (Article VII.H) | ✅ [Google Drive: Compliance doc](https://docs.google.com/document/d/1ydxH7qy9_IVVnT33qraeCzRWWiYuXJ533y_yks1cqxA/edit) | Products embodying subject inventions must be manufactured substantially in the US |
| ITAR/EAR compliance required, flow-down to subcontracts (Article XVII) | ✅ [Google Drive: Compliance doc](https://docs.google.com/document/d/1ydxH7qy9_IVVnT33qraeCzRWWiYuXJ533y_yks1cqxA/edit) | Full ITAR (22 CFR 120-130) and EAR (15 CFR 730-774) |
| MIL-STD-882E system safety — safety-critical components must be identified and verified | ✅ [Google Drive: Compliance doc](https://docs.google.com/document/d/1ydxH7qy9_IVVnT33qraeCzRWWiYuXJ533y_yks1cqxA/edit) | BMS is safety-critical — must be on safety-critical component list |
| UN 38.3 transportation safety certification required for all cells and prototypes | ✅ [Google Drive: Compliance doc](https://docs.google.com/document/d/1ydxH7qy9_IVVnT33qraeCzRWWiYuXJ533y_yks1cqxA/edit) | Phase IV deliverable |
| TikTok (ByteDance) prohibited on all IT used for this contract (Article XV) | ✅ [Google Drive: Compliance doc](https://docs.google.com/document/d/1ydxH7qy9_IVVnT33qraeCzRWWiYuXJ533y_yks1cqxA/edit) | Including contractor-owned/employee devices |

---

## 7. Source Quick Reference

| Document | Location | What It Confirms |
|----------|----------|-----------------|
| 3 ASOS MEETING (3/27/2026) | [Notion](https://www.notion.so/2f102bfd40aa80ca98d6e8df3ff0585d) | V1 field performance, Shaw's V2 asks, operating theaters, BB-2590 request, Yeti 3000 reference, packs specs, weight target |
| ARES Case Requirement Descoping | [Google Drive](https://docs.google.com/document/d/13syaaY1BnqKDE3kMJTMPevRMY7-HxCucVKJ6jxhONTE) | V1 data, user feedback, V2 CONOP requirements (original), descoped items, open questions |
| ARES Architecture CONOP | [Google Drive](https://docs.google.com/document/d/1fC3zgq_m0ZLectuoVEIIm2yL5Sl6YsVE-L3Lu567MW0) | Delivery timeline (Pack Mar 31, Case Apr 30, Trailer Aug 31, ISU Dec 31), Case user story (now corrected/descoped) |
| DIU PRISM Solution Brief | [Google Drive](https://docs.google.com/document/d/1pN3hl1o-snDsdUR1vXi4UCb1F-NbLgYvnXM0XkxHRl0) | -60°C marketing claim (Safire-authored), pack specs (50.4V, 1.5 kWh, 25 lbs), system capabilities |
| Compliance doc | [Google Drive](https://docs.google.com/document/d/1ydxH7qy9_IVVnT33qraeCzRWWiYuXJ533y_yks1cqxA/edit) | Article XIV PRC prohibition, Article VII.H US manufacturing preference, ITAR/EAR, MIL-STD-882E, UN 38.3 |
| ARES Contract Mod Discussion (Jan 30, 2026) | [Notion](https://www.notion.so/2f802bfd40aa8041bbacd357681e98c2) | Yeti 1500x as COTS competitor (Dana Teague); SLTV→Case swap approved by Dana |
| Ares Descoping — Summary | [[Meetings/Ares Descoping — Summary]] | Hot swap definition, COTS BMS decision, e-paper display, CAN comms, carry-on descoped |
| ARESV2 Project Requirements (Apr 15) | [[Meetings/2026-04-15T16-50-ARESV2-ProjectRequirements]] | NEMA 5-20, blackout mode, one AC switch, e-ink+interior display, PoE descoped |
| ARES Requirements Talk (Apr 16) | [[Meetings/2026-04-16T12-50-ARES-requirements-talk]] | -40°C design goal, blind-mate descoped, MPPT descoped, non-touch interior UI, CAN topology |
| ARES BMS Sourcing | [[ARES/ARES Battery Pack — BMS Sourcing]] | DALY lab units on hand; Orion Jr. 2 as compliant path; PRC compliance analysis |

---

## Related

- [[Planning/ARES Case V2 — Requirements Structure]]
- [[ARES/ARES Project — Research Insights (April 15 2026)]]
- [[Meetings/Ares Descoping — Summary]]
- [[Meetings/2026-04-16T12-50-ARES-requirements-talk]]
- [[Daily Notes/2026-04-15]]
# Needs Shaw on Friday
| **Nett Warrior interface — connector, voltage, current, and data scope** | ❓ Needs Shaw | Requirement REQ-PWR-003 is customer-stated Must but untestable as written. Hardware Summary (Safire-authored) states "data is accessible via Nett Warrior for ATAK/EUD integration" — implying power + data, not just power. Four things unresolved: (1) specific EUD device 3rd ASOS runs, (2) power-only vs. power+data for V2, (3) connector PN and voltage/current to match their field harness, (4) whether NW port stays live during Blackout mode. |
| **Nett Warrior — data protocol and firmware scope** | ❓ Needs Shaw | If ARES telemetry (SoC, SoH) over the NW connector is in scope for V2, this adds firmware work not currently captured in any Linear ticket. Must be explicitly scoped or deferred before April 30. |
