---
title: US-02 — Squadron Commander — Mission Planning & Fleet Triage
date: 2026-04-02
type: user-story
status: draft
version: 0.1
story-id: US-02
project: Bolt
tags:
  - bolt
  - user-story
  - eos
  - persona
  - squadron-commander
  - fleet
  - ukraine
  - requirements
related:
  - "[[Bolt Dev]]"
  - "[[Bolt Hardware - Meeting Notes & Action Items]]"
---

# US-02 — Squadron Commander: Mission Planning & Fleet Triage

**Bolt product hub:** [[Bolt Dev]] · [[Bolt Hardware - Meeting Notes & Action Items]]

**Persona:** Squadron Commander (SC)
**Scenario:** Ukraine — Land-Based Swarm Operation
**Scope:** Full soup-to-nuts: pre-mission planning → active mission monitoring → post-mission debrief
**Depends on:** US-01 (Field Technician install complete — 40 Bolts live on mesh)

| Field | Value |
|---|---|
| Story ID | US-02 |
| Version | 0.1 — DRAFT |
| Persona | Squadron Commander (SC) |
| Scenario | Ukraine — land-based swarm, dense urban/rural terrain |
| Fleet Size | 40 drone assets, 40 Bolts, 10 Storms |
| Success Criterion | Commander makes go/no-go and resource decisions from a single dashboard without querying individual operators |
| Author | TBD |

---

## 1. Context & Assumptions

| Parameter | Value | Notes |
|---|---|---|
| Location | Command center, 15–20 km behind front line | Covered, powered, fiber or LTE available |
| Fleet | 40 x mixed-OEM drone assets, all Bolt-equipped | Battery types vary across vendors |
| Connectivity | Full EOS connectivity at command center; intermittent at FOB | Storm mesh provides out-of-band telemetry |
| Charging resources | 2 chargers for entire fleet | Major constraint — scheduling matters |
| Commander experience | Experienced with drone ops; new to EOS | Understands the problem space, not the tool |
| Time pressure | Active operational tempo — next sortie in 6 hours | No time to chase operators for status |

---

## 2. Persona

**Who:** Lieutenant Colonel Petrenko. Commands a drone unit operating mixed-OEM suitcase-scale drones. Has 3 operators in the field and 1 at a forward operating base. Has lost assets to mid-mission battery failure before — it costs money, it costs missions, and it costs lives when a drone crashes in enemy territory.

**Motivation:** Know the energy state of every asset at all times. Make smarter mission decisions. Stop losing drones to dead batteries.

**Core need:** A single pane of glass across all vendors, all asset types, all operators — without having to radio anyone.

**Key metric:** Mission completion rate. Battery-related failure rate. Drone loss rate.

**Does NOT care about:** LoRa mesh topology, Bolt connector types, firmware versions, SoC algorithm details.

---

## 3. The User Story — Narrative

### PHASE 1 — PRE-MISSION PLANNING (T-minus 6 hours)

Petrenko opens EOS on his command tablet. He sees 38 of 40 assets online — the 2 intermittent ones from last night's install are still flagging. He notes their positions and decides they'll fly support roles, not lead.

He pulls up the fleet battery health view. EOS shows him a sorted list: 34 assets green (above 70% SoH), 4 amber (60–70%), 0 red. The 6 quarantined batteries from last night's triage are already out of the picture — the field tech handled that. He didn't have to ask.

He checks state of charge across the fleet. 28 assets are at 90%+ charge. 10 are between 60–89%. 2 are below 60% — those need to charge before the sortie. He has 2 chargers. EOS shows him a recommended charging schedule: plug in the 2 low assets now, they'll be ready in 3.5 hours, well before launch.

He switches to the mission planning view. He draws a patrol corridor on the map — 18 km out, loop back. EOS overlays the estimated battery consumption for that route given current weather (wind, temperature) and asset load. It tells him: 31 of 40 assets can complete the full route. 9 should be tasked to shorter legs or held in reserve.

He assigns assets to roles. No radio calls. No spreadsheets. Five minutes of planning.

---

### PHASE 2 — LAUNCH & ACTIVE MONITORING (T+0 to T+4 hours)

Assets deploy. Petrenko watches the map. Each drone is a dot with a color — green, amber, red — representing live battery state. As they fly, the colors update in near-real-time via the Bolt mesh through Storm backhaul.

At T+1h, one asset goes amber. EOS flags it automatically and pushes a notification. Petrenko checks — it's flying into a headwind sector. EOS projects it won't complete the full route. He radios the operator: bring it back early. It lands with 18% remaining. Without EOS, that call would have been a guess — or a crash.

At T+2h, two assets go out of LoRa range — into a dense urban sector. EOS holds their last known state (74% and 81%) and marks them out-of-range rather than dead. Petrenko knows they're likely fine. When they re-emerge 25 minutes later, EOS reconciles the gap and updates SoC. Both still green.

At T+3h, the low-battery threshold triggers on 3 assets simultaneously. EOS alerts Petrenko. He instructs operators to begin return. All 3 land safely. Mission continues with remaining assets.

---

### PHASE 3 — POST-MISSION DEBRIEF (T+5 hours)

All assets returned. Petrenko pulls up the post-mission report in EOS.

He sees: full discharge history per asset, 3 early returns flagged with reason (low battery), 1 anomalous discharge pattern on asset #14 (discharged 40% faster than modeled — possible cell degradation). EOS flags asset #14 for maintenance review.

He checks the charging queue. EOS automatically schedules the returned fleet across the 2 chargers, prioritizing the assets assigned to the next sortie. He doesn't have to think about it.

He sends a one-paragraph resupply request to logistics: 8 replacement batteries, 2 priority. EOS generated the numbers. He just signed off.

---

## 4. Derived Requirements

### 4.1 Fleet Dashboard

| ID | Requirement | Type |
|---|---|---|
| FR-16 | EOS shall provide a single fleet dashboard showing all Bolt-equipped assets with real-time battery SoC, SoH, and GPS position | FR |
| FR-17 | Fleet view shall be filterable and sortable by SoC, SoH, asset type, and operator assignment | FR |
| FR-18 | EOS shall display each asset's status as a color-coded indicator (green/amber/red) based on configurable SoC and SoH thresholds | FR |
| FR-19 | EOS shall distinguish between offline (no signal ever), out-of-range (last known state), and active nodes — with timestamp on last-known state | FR |

### 4.2 Mission Planning

| ID | Requirement | Type |
|---|---|---|
| FR-20 | EOS shall allow the commander to define a mission route and calculate estimated battery consumption per asset based on route distance, current SoC, weather inputs (temp, wind), and asset load | FR |
| FR-21 | EOS shall identify which assets can complete a defined route and which should be assigned shorter legs or held in reserve | FR |
| FR-22 | EOS shall provide a charging schedule recommendation given number of available chargers and time to mission launch | FR |
| NFR-08 | Mission planning calculations shall complete within 10 seconds of route input | NFR |

### 4.3 Active Monitoring & Alerting

| ID | Requirement | Type |
|---|---|---|
| FR-23 | EOS shall push real-time alerts when any asset crosses a configurable low-battery threshold during a mission | FR |
| FR-24 | EOS shall project remaining range/flight time for flagged assets at time of alert, based on current discharge rate | FR |
| FR-25 | EOS shall reconcile on-device Coulomb count data with network telemetry upon reconnection and update SoC without requiring commander input | FR |

### 4.4 Post-Mission & Anomaly Detection

| ID | Requirement | Type |
|---|---|---|
| FR-26 | EOS shall generate a post-mission report per sortie including: discharge history per asset, early returns with reason, anomalous discharge events, and resupply recommendation | FR |
| FR-27 | EOS shall flag any asset whose discharge rate deviates more than [TBD]% from the modeled rate for that asset type and route as a maintenance alert | FR |
| FR-28 | EOS shall automatically generate a charging queue for returned assets, prioritizing assets assigned to the next planned sortie | FR |

---

## 5. Acceptance Criteria

| AC# | Criterion | How Verified |
|---|---|---|
| AC-11 | Commander can assess full fleet battery status (40 assets) in under 2 minutes without querying any operator | Timed usability test |
| AC-12 | Mission planning view correctly identifies assets that cannot complete a defined route based on current SoC | Simulation test with known SoC values and route |
| AC-13 | EOS charging schedule correctly sequences 40 assets across 2 chargers and confirms readiness before a defined launch time | Integration test |
| AC-14 | Low-battery alert fires within 30 seconds of asset crossing threshold during active mission | Live test with threshold-triggered battery |
| AC-15 | Out-of-range asset shows last-known state + timestamp; does not show as dead | Range test — walk asset out of mesh |
| AC-16 | Post-mission report generated automatically within 5 minutes of last asset returning | Integration test |
| AC-17 | Anomalous discharge event on asset #14-style scenario is flagged without commander input | Test with artificially accelerated discharge profile |

---

## 6. Open Questions

| # | Question | Impact | Owner |
|---|---|---|---|
| UQ-08 | What weather data inputs does EOS have access to? Manual entry, integrated API, or sensor data from Storm nodes? | FR-20, FR-21 | Engineering / EOS |
| UQ-09 | What is the anomalous discharge deviation threshold that triggers a maintenance flag? | FR-27 | Engineering / BD |
| UQ-10 | Does the commander set SoC/SoH thresholds himself in EOS, or are they preset? Who can change them? | FR-18, FR-23 | Product |
| UQ-11 | Is the charging schedule recommendation advisory (commander approves) or does EOS control charger hardware directly? | FR-22, FR-28 | Engineering / BD |
| UQ-12 | What is the resupply recommendation algorithm based on — mission count, SoH degradation curve, or fixed cycle count? | FR-26 | Engineering |
| UQ-13 | Can the commander view historical sortie data across multiple missions, or is EOS session-based? | FR-26 | EOS / Product |

---

## 7. Traceability to ERD & US-01

| Story Req | ERD Section | US-01 Link |
|---|---|---|
| FR-16, FR-17, FR-18 | ERD §6.2 Telemetry | Depends on US-01 FR-10 (EOS visibility) |
| FR-19 | ERD §5.3 Network Topology | Depends on US-01 FR-11 (out-of-range vs offline) |
| FR-20, FR-21 | ERD §6.2 Telemetry (GPS, SoC) | New — not yet in ERD |
| FR-22, FR-28 | EOS scope | New — not yet in ERD |
| FR-23, FR-24 | ERD §6.2 Telemetry | Depends on US-01 FR-14 (Coulomb counting) |
| FR-25 | ERD §6.3 SoC | Depends on US-01 FR-15 (EOS reconciliation) |
| FR-26, FR-27 | EOS scope | New — anomaly detection not yet in ERD |
