---
title: US-02 — Field Operator — Carry & Deploy in Austere Conditions
date: 2026-04-15
type: user-story
status: draft
version: 0.1
story-id: US-02
project: ARES Case V2
tags:
  - ares
  - user-story
  - case-v2
  - persona
  - field-operator
  - mobility
  - arctic
  - cold-weather
  - requirements
  - 3rd-asos
related:
  - "[[Planning/ARES Case V2 — Requirements Structure]]"
  - "[[ARES/US-01 TACP Operator — Power and Charge]]"
  - "[[Meetings/Ares Descoping — Summary]]"
  - "[[Meetings/2026-04-15T11-05-April-15th-2026-stand-up-and-ARES]]"
---

# US-02 — Field Operator: Carry & Deploy in Austere Conditions

**ARES product hub:** [[Planning/ARES Case V2 — Requirements Structure]]

**Persona:** Field Operator / Equipment Handler (3rd ASOS)
**Scenario:** Cold-weather / Arctic forward deployment — JLTV transit, rough terrain off-load, case setup at -30°C to -50°C
**Scope:** Load-out at base → vehicle transit in cold → off-load at forward position → first power-up at temperature
**Depends on:** US-01 (case must deliver power once deployed; this story covers getting it there and making it work at temp)

| Field | Value |
|---|---|
| Story ID | US-02 |
| Version | 0.1 — DRAFT |
| Persona | Field Operator / Equipment Handler |
| Scenario | Arctic/cold-weather deployment, JLTV transit, forward off-load |
| Ambient Temperature | -30°C to -50°C (storage/transit); -60°C worst case |
| Success Criterion | Single operator transports, deploys, and achieves rated power output from the case at forward position without special tooling or external heat source |
| Author | Mario Rodriguez |

---

## 1. Context & Assumptions

| Parameter | Value | Notes |
|---|---|---|
| Climate | Arctic / extreme cold: -30°C to -50°C ambient at position | -60°C worst-case storage per contract requirement |
| Transit vehicle | JLTV or equivalent light tactical vehicle | Case rides in cargo area — unheated or minimally heated |
| Terrain | Unpaved, uneven, potentially snow/ice covered at off-load point | Wheels must handle loose/uneven surfaces |
| Personnel | One operator, may be wearing heavy cold-weather gloves | No assistance assumed; single-operator handling required |
| Case weight | ~[TBD] lbs with two packs installed | Must be moveable by one person; wheels are critical |
| Cold soak scenario | Case stored or transported at -50°C for up to 8 hours before use | Internal heaters must recover to rated output within [TBD] minutes |
| IP environment | Rain, snow, mud, dust during transit and off-load | Enclosure must protect electronics and batteries |
| Prior art | ARES Case V1 existed (Pelican-class alpha); V2 is successor | V1 learnings inform V2 form factor decisions |

---

## 2. Persona

**Who:** Staff Sergeant Rivera, an equipment specialist assigned to 3rd ASOS. She is responsible for moving the team's kit — including the ARES case — from the vehicle to the forward position and getting it operational before the TACP team needs it. She is not the primary end-user of the power outputs; she is the person who makes sure the case arrives in one piece, survives the cold, and delivers rated power when Ghost plugs his radio in.

**Motivation:** Get the case there. Get it working. Don't let the cold kill it. Don't put a second person's job on a single trip.

**Core need:** A case she can handle alone, that survives being thrown in a JLTV cargo area at -50°C and still powers up reliably when she gets it to the position.

**Key metric:** Time to first rated power output after cold-soak. Single-operator deployability. Zero cold-weather failures.

**Does NOT care about:** Inverter efficiency, BMS cell balancing algorithms, CAN bus topology, firmware build versions.

---

## 3. The User Story — Narrative

### PHASE 1 — LOAD-OUT AT BASE (T-minus 3 hours)

Rivera loads the case at the motor pool. Both packs are installed, case is charged. She tips it onto its wheels — one person, manageable. She rolls it across the gravel parking area to the JLTV. The wheels handle it. She lifts the case into the cargo area using the side handles. It's heavy but doable. She does not ask for help.

She notes the temperature: -28°C and dropping. She has done this in worse.

The case is secured in the cargo bed. It is not in a heated bay. For the next 6 hours, it will ride at ambient temperature.

---

### PHASE 2 — VEHICLE TRANSIT IN COLD (T-minus 3 hours to T+0)

The JLTV moves forward. Roads are unpaved from the last 15 km. The case takes hits — not extreme, but consistent vibration and occasional sharp jolts over frozen ruts. The case enclosure handles it. Nothing comes loose. The wheels don't break off.

Ambient temperature at destination: -46°C. The case has been cold-soaked for nearly 6 hours.

---

### PHASE 3 — OFF-LOAD AT FORWARD POSITION (T+0 to T+15 minutes)

Rivera drops the tailgate. She pulls the case to the edge and tips it onto its wheels. Snow on the ground. The wheels roll — not perfectly, but well enough to get it 20 meters to the covered setup point.

She is wearing heavy gloves. She flips open the latches and opens the case. No small screws. No fiddly mechanisms. The controls she needs to interact with are large enough for gloved hands.

She presses the power button — hard switch, not a capacitive pad. The case comes on. She hears no relay click (solid-state — as it should be). The e-paper display updates: Pack 1 at 74% SoC, Pack 2 at 76% SoC. The internal heaters have already been running since she powered it on.

---

### PHASE 4 — FIRST POWER-UP AT TEMPERATURE (T+15 to T+30 minutes)

The display shows operating temperature is below minimum for rated output — internal heaters are warming the pack bays. Rivera waits. She has been briefed: in Arctic conditions, allow [TBD] minutes warm-up before loading the outputs.

At T+22 minutes, the temperature indicator clears. She notifies Ghost: "Power's up." He plugs in the radio. 120VAC output is live. Full power. No hesitation. The case is doing exactly what it is supposed to do at -46°C ambient with no external heat source, no generator, and no drama.

She notes the time: 22 minutes from power-on to rated output in -46°C. Within spec.

---

## 4. Derived Requirements

### 4.1 Mobility & Form Factor

| ID | Requirement | Type |
|---|---|---|
| FR-15 | The case shall include integrated wheels capable of rolling over unpaved, uneven, and snow/ice covered surfaces under full loaded weight | FR |
| FR-16 | The case shall include a handle or tow system enabling single-operator ground transport | FR |
| FR-17 | The case shall include lift handles enabling a single operator to load/unload from a standard tactical vehicle cargo area | FR |
| FR-18 | All operator-accessible controls and latches shall be operable while wearing standard cold-weather gloves (USGI-style) | FR |

### 4.2 Thermal — Cold Weather Operation

| ID | Requirement | Type |
|---|---|---|
| FR-19 | The case shall operate and deliver rated power output at ambient temperatures from -40°C to +60°C | FR |
| FR-20 | The case shall support Arctic operations to -60°C ambient via internally-powered heater elements | FR |
| FR-21 | The case shall achieve rated power output within [TBD] minutes of power-on following a cold-soak at -50°C for 8 hours | FR |
| FR-22 | Internal heaters shall be powered by the installed battery packs with no external power source required | FR |
| FR-23 | The case shall indicate to the operator when it has reached rated operating temperature and outputs are available at full capacity | FR |
| NFR-02 | The case thermal design shall allow individual packs to be uninsulated (for heat dissipation in hot environments) while the case provides insulation during cold operations | NFR |

### 4.3 Environmental Protection

| ID | Requirement | Type |
|---|---|---|
| FR-24 | The case enclosure shall meet ingress protection rating of IP[TBD] against rain, snow, and mud during transit and deployment | FR |
| FR-25 | The case shall survive transportation vibration and shock consistent with JLTV cargo transit on unpaved roads per MIL-STD-810 [TBD section] | FR |

### 4.4 Pack Integration

| ID | Requirement | Type |
|---|---|---|
| FR-26 | The case shall house two removable ARES battery packs in dedicated, keyed slots | FR |
| FR-27 | Pack insertion and removal shall be possible with one hand while wearing cold-weather gloves | FR |

---

## 5. Acceptance Criteria

| AC# | Criterion | How Verified |
|---|---|---|
| AC-08 | Single operator can load a fully-packed case into JLTV cargo area without assistance | Operator test, standard JLTV cargo height |
| AC-09 | Wheels roll and steer over loose gravel and packed snow under full loaded weight | Ground roll test on gravel and snow surfaces |
| AC-10 | All latches, switches, and pack handles operable while wearing USGI cold-weather gloves | Gloved operator usability test |
| AC-11 | Case delivers rated AC output within [TBD] minutes of power-on after 8-hour cold soak at -50°C | Thermal chamber test: -50°C soak, power on, time to rated output |
| AC-12 | Case operates (sustains power output) at -40°C ambient with no warm-up period | Thermal chamber functional test at -40°C |
| AC-13 | Case enclosure passes IP[TBD] rain and dust test | Certified IP test |
| AC-14 | Case survives MIL-STD-810 vibration/shock profile and operates nominally post-test | Vibration/shock test per applicable section |
| AC-15 | Temperature-ready indicator activates before operator connects loads after cold-soak | Thermal chamber test with operator observation |

---

## 6. Open Questions

| # | Question | Impact | Owner |
|---|---|---|---|
| UQ-07 | What IP rating is required — IP65 (dust/jet water), IP67 (immersion 1m), or other? | FR-24, AC-13 | Shaw / 3rd ASOS |
| UQ-08 | What is the acceptable warm-up time to rated output after a cold soak at -50°C? 15 min? 30 min? | FR-21, AC-11 | Shaw / 3rd ASOS |
| UQ-09 | Is -60°C a storage-only requirement or does the case need to power up and operate at -60°C (with warm-up)? | FR-20 | Shaw / 3rd ASOS |
| UQ-10 | What is the exact maximum total weight (with 2 packs) that remains single-operator loadable? 60 lbs? 70 lbs? | FR-17 | Shaw / 3rd ASOS / Human Factors |
| UQ-11 | Does MIL-STD-810 apply formally (certification required) or is it a design target? | FR-25, AC-14 | Darren / Contract |
| UQ-12 | Is wheel terrain requirement unpaved road only or must it handle snow/ice/mud offroad? | FR-15, AC-09 | Shaw / 3rd ASOS |

---

## 7. Traceability

| Story Req | Requirements Structure | Design Decision |
|---|---|---|
| FR-15, FR-16, FR-17 | REQ-MOB-003 | Integrated wheel assembly + telescoping handle; side lift handles |
| FR-18 | REQ-HMI-004 (glove-compatible controls) | Hard switches, large format; latch design per mechanical (Justin) |
| FR-19, FR-20, FR-21, FR-22 | REQ-MOB-001, REQ-MOB-002 | PTC heater elements in pack bays, thermostat-controlled, powered from cell stack |
| FR-23 | REQ-HMI-005 (fault/status indication) | Temperature-ready indicator on e-paper display or dedicated LED |
| FR-24 | REQ-MOB-004 | Enclosure IP rating — TBD pending Shaw confirmation |
| FR-25 | REQ-MOB-004 | MIL-STD-810 design target — confirm certification requirement |
| FR-26, FR-27 | REQ-MOB-005 | Keyed pack bay with glove-accessible latch (mechanical — Justin SAF-165) |
