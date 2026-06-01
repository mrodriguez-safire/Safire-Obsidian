---
title: ARES Case V2 — Requirements Structure
date: 2026-04-15
author: Mario Rodriguez
tags:
  - ares
  - requirements
  - systems-engineering
  - case-v2
  - user-story
  - friday-deadline
type: requirements
status: draft
project: ARES Case V2
---

# ARES Case V2 — Requirements Structure

> **Purpose:** Anchor all requirements and design decisions to customer-validated user stories. Structure: User Story → Requirements → Design Decisions.
> **Deadline:** Friday April 17, 2026 — Requirements Lockdown sprint milestone
> **Customer POC:** Captain Shaw, 3rd ASOS
> **Contract:** FA94512590001

> [!warning] CONOP User Story Correction
> The ARES Architecture CONOP contains a Case user story anchored to "civilian-plausible for commercial air travel." This was **explicitly descoped** as not a real program constraint for this configuration. The user stories below are the corrected versions, grounded in 3rd ASOS field reality. Verify against Captain Shaw before Friday.

> [!info] EOS Integration Deferred
> EOS integration is not in scope for this iteration. The focus is on contract delivery to 3rd ASOS by April 30. Remote energy monitoring and dashboard integration are enhancements for future iterations; they do not block the MVP requirements. Case shall function fully standalone without EOS connectivity.

---

## How This Document Works

```
User Story  →  "Who needs what, and why" (operator-perspective, technology-agnostic)
   ↓
Requirement →  "What the system must do/be" (testable, traceable, tagged COTS vs Custom)
   ↓
Design Dec. →  "How we satisfy the requirement" (can change without invalidating the req.)
```

If a requirement can't be traced to a user story, it's scope creep or an unvalidated assumption. If a design decision changes, the requirement should still hold.

---

## User Stories

### US-01 — Power & Charge → [[ARES/US-01 TACP Operator — Power and Charge]]

> *As a TACP operator on an expeditionary deployment with 3rd ASOS, I want a portable power hub that can run and charge my mission equipment — radios, laptops, sensors, and UAS — and recharge my fielded military batteries (BB-2590/BB-5590), without a generator, so that I can sustain operations in austere environments without fuel resupply risk, acoustic signature, or IR signature compromise.*

**Acceptance:** Operator can power Net Warrior, ATAK device, and at least one laptop simultaneously from the case in the field, with no generator present, for a minimum of 6 hours of operation. Case supports charging of BB-2590 and BB-5590 military batteries via adapter. *(Note: V1 field data showed ~2.7 hrs at full load — 6-hour sustained operation may require multi-case deployment. Confirm single-case vs. multi-case expectation with Shaw before Friday.)*

---

### US-02 — Carry & Deploy → [[ARES/US-02 Field Operator — Carry and Deploy]]

> *As a field operator deploying with 3rd ASOS in cold-weather or Arctic conditions, I want a power case I can transport by vehicle or on the ground and that does not degrade in extreme cold, so that I can maintain operational energy readiness regardless of climate or logistics constraints.*

**Acceptance:** Case is operable and provides rated output at -40°C (validated). Ground mobility via integrated wheels. Fits in or alongside standard JLTV/vehicle cargo.

---

### US-03 — HMI & Operator Awareness → [[ARES/US-03 TACP Operator — HMI and Operator Awareness]]

> *As a TACP operator in a contested low-light environment, I want to monitor battery state and control power outputs without emitting visible light or RF signals, so that my team's position is not compromised during night operations or EMCON conditions.*

**Acceptance:** Operator can read SoC and manage outputs in <1 lux ambient without activating any light source. All RF can be killed via a single hardware control.

---

## Requirements

> Legend — Source: `[C]` = Customer-stated · `[D]` = Derived from user story · `[A]` = Assumed (needs validation with Shaw)
> Build: `COTS` = buy/configure · `Custom` = in-house design/firmware

---

### PWR — Power Output

| ID          | Requirement                                                                                          | Source | Build  | Priority | Verification                                   | Status         |
| ----------- | ---------------------------------------------------------------------------------------------------- | ------ | ------ | -------- | ---------------------------------------------- | -------------- |
| REQ-PWR-001 | The case shall provide AC power output at 120VAC ±5%, 60Hz via at minimum one NEMA 5-20 receptacle. | [C]    | COTS   | Must     | Measure output under rated load                | Open           |
| REQ-PWR-002 | The case shall provide a minimum of two USB-C PD 3.1 ports capable of up to 240W per port (EPR).    | [D]    | COTS   | Must     | PD negotiation test at 240W                    | Open           |
| REQ-PWR-003 | The case shall provide a Nett Warrior compatible power/data interface.                               | [C]    | COTS   | Must     | Interface with NW-class device (e.g. PRC-117G) | Open           |
| REQ-PWR-004 | The case shall accept two removable ARES battery packs providing a combined energy of ≥3.0 kWh.      | [D]    | Custom | Must     | Full discharge test with two packs installed   | Open           |
| REQ-PWR-005 | Hot-swap of a single battery pack shall not interrupt AC or USB-C output for more than [TBD]ms.      | [D]    | Custom | Must     | Oscilloscope measurement during pack swap      | **Needs Shaw** |
| REQ-PWR-006 | The case inverter shall provide ≥2 kW continuous AC output.                                          | [D]    | COTS   | Must     | Load bank test at 2 kW for 30 min              | Open           |

---

### CHG — Charging Input

| ID          | Requirement                                                                                                                                      | Source | Build | Priority | Verification                              | Status         |
| ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------ | ------ | ----- | -------- | ----------------------------------------- | -------------- |
| REQ-CHG-001 | The case shall accept AC input charging from 100–240VAC, 50/60Hz (global shore power).                                                           | [C]    | COTS  | Must     | Functional test at 120VAC and 240VAC      | Open           |
| REQ-CHG-002 | The case shall accept DC input charging from 12V and 24V vehicle bus.                                                                            | [C]    | COTS  | Must     | Functional test at 12V and 24V            | Open           |
| REQ-CHG-003 | The case shall accept DC input from a ~28V military vehicle bus.                                                                                 | [C]    | COTS  | Should   | Functional test at 28V                    | Open           |
| REQ-CHG-004 | Multi-source charging inputs shall be provided via a discrete adapter/cable kit rather than built-in connectors for each source.                 | [D]    | COTS  | Should   | Adapter kit compatibility review          | **Needs Shaw** |
| REQ-CHG-005 | The case shall support charging of BB-2590 and BB-5590 military batteries via a dedicated adapter included in the adapter/cable kit.             | [C]    | COTS  | Should   | BB-2590 charge cycle test to full capacity | **Needs Shaw** |

---

### MOB — Mobility & Form Factor

| ID          | Requirement                                                                                                      | Source | Build  | Priority | Verification                                    | Status         |
| ----------- | ---------------------------------------------------------------------------------------------------------------- | ------ | ------ | -------- | ----------------------------------------------- | -------------- |
| REQ-MOB-001 | The case shall operate (provide rated power output) across an ambient temperature range of -40°C to +60°C.       | [C]    | Custom | Must     | Thermal chamber test at limits                  | Open           |
| REQ-MOB-002 | The case shall support Arctic operations down to -60°C via internal heating elements.                            | [C]    | Custom | Must     | Functional test at -60°C                        | Open           |
| REQ-MOB-003 | The case shall include integrated wheels and a handle/tow system for ground transport by a single operator.      | [D]    | Custom | Must     | Operator transport test on unpaved surface      | Open           |
| REQ-MOB-004 | The case enclosure shall meet ingress protection rating of IP[TBD].                                              | [A]    | Custom | Must     | IP certification test                           | **Needs Shaw** |
| REQ-MOB-005 | The case shall carry two ARES battery packs simultaneously in dedicated slots.                                   | [C]    | Custom | Must     | Physical fit check with two packs installed     | Open           |

---

### HMI — Human-Machine Interface

| ID          | Requirement                                                                                                                                  | Source | Build  | Priority | Verification                                  | Status |
| ----------- | -------------------------------------------------------------------------------------------------------------------------------------------- | ------ | ------ | -------- | --------------------------------------------- | ------ |
| REQ-HMI-001 | The case shall display pack state-of-charge (SoC) without requiring active backlight illumination.                                           | [C]    | Custom | Must     | Readability test in <1 lux environment        | Open   |
| REQ-HMI-002 | The case shall support a hardware Blackout / Night-Watch mode that disables all light emission from the case.                                | [C]    | Custom | Must     | Lux meter at 1m in blackout mode = 0          | Open   |
| REQ-HMI-003 | The case shall support a hardware EMCON mode that disables all RF emissions (BLE, etc.).                                                     | [C]    | Custom | Must     | RF spectrum analysis confirms no emissions    | Open   |
| REQ-HMI-004 | Primary power control functions (output enable, shutdown) shall be implemented with hard physical switches, not capacitive or soft controls. | [C]    | Custom | Must     | Field usability review with gloves            | Open   |
| REQ-HMI-005 | The case shall display or indicate fault states to the operator without requiring an external device.                                        | [D]    | Custom | Should   | Fault injection test with no connected device | Open   |

---

### COM — Communications & Software

| ID          | Requirement                                                                                                           | Source | Build  | Priority | Verification                               | Status |
| ----------- | --------------------------------------------------------------------------------------------------------------------- | ------ | ------ | -------- | ------------------------------------------ | ------ |
| REQ-COM-001 | Each installed battery pack shall report SoC, SoH, voltage, current, and temperature to the case coordinator via CAN bus. | [D] | Custom | Must | CAN bus message validation               | Open   |
| REQ-COM-002 | The case coordinator shall uniquely address each installed pack by slot position.                                     | [D]    | Custom | Must     | Address resolution test with 1 and 2 packs | Open   |
| REQ-COM-003 | The case firmware shall support over-the-air (OTA) updates via [TBD interface].                                       | [D]    | Custom | Should   | OTA update test                            | Open   |

---

## Design Decisions

> Design decisions are *how* we satisfy a requirement. They can change — requirements should not unless the user story changes.

| Req. ID         | Decision                                                                                      | Rationale                                                                                              | Alternatives Considered                                                                       | Status         |
| --------------- | --------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------- | -------------- |
| REQ-PWR-001     | COTS NEMA 5-20 outlet, panel-mounted, with integrated breaker                                 | Proven field component; no custom electronics required                                                 | NEMA 5-15 (lower current) — insufficient for 2kW loads                                        | Decided        |
| REQ-PWR-002     | COTS USB-C PD 3.1 EPR controller (TI TPS25750 or equiv.)                                      | COTS reduces firmware scope; well-supported PD stack                                                   | Custom discrete solution — cost + time not justified                                          | TBD            |
| REQ-PWR-005     | Pre-charge circuit in COTS BMS manages hot-swap blip; target <500ms (to confirm with Shaw)    | COTS BMS handles pre-charge automatically; avoids custom FET sequencing                                | True UPS-grade ride-through — descoped; over-engineered for this use case                     | **Needs Shaw** |
| REQ-CHG-001–004 | Discrete adapter/cable kit (not built-in multi-port charger)                                  | Reduces case weight and complexity; adapter kit is standard field logistics                            | Built-in multi-input charger — too heavy, more failure points                                 | Decided        |
| REQ-CHG-005     | BB-2590/BB-5590 adapter added to kit; COTS charging module (SMBus-capable)                    | Operator-standard battery format; Shaw explicitly requested 3/27; COTS module avoids custom design     | Custom charger circuit — not justified given COTS availability                                | **Needs Shaw** |
| REQ-MOB-002     | PTC heater elements powered from cell stack; thermostat-controlled; co-located with pack bays | Self-powered from stored energy; no external power required for Arctic startup                         | External heater blanket — not integrated, user burden                                         | Decided        |
| REQ-HMI-001     | E-paper display (Waveshare or equiv.) with hardware-controlled LED front light, default OFF   | Zero power draw when static; retains last SoC reading through power interruptions; blackout-compatible | LCD — backlight always on, fails REQ-HMI-002; segment LEDs — insufficient for diagnostic info | Decided        |
| REQ-HMI-002     | Single hard switch kills all illumination; e-paper retains state at zero power                | E-paper inherently satisfies blackout with one switch; no firmware dependency for basic blackout       | Software-controlled blackout — adds firmware dependency, single point of failure              | Decided        |
| REQ-HMI-003     | Hardware EMCON kill switch on BLE module (same pattern as ARES Pack)                          | Consistent with ARES Pack architecture; hardware enforcement not software                              | Software BLE disable — not acceptable for EMCON (software bugs = mission risk)                | Decided        |
| REQ-COM-001     | CAN-FD bus; case coordinator (Mario — SAF-52) as master; packs as producers                   | Consistent with ARES Pack CAN-FD architecture; low latency, high reliability                           | I2C/SPI — not appropriate for multi-node field hardware                                       | Decided        |
| REQ-COM-002     | Slot addressing via connector pin encoding (hardware ID)                                      | No firmware needed for address assignment; no configuration error possible in field                    | Software-assigned addresses — fragile, requires initialization sequence                       | TBD            |

---

## Open Questions for Friday's Working Session

> These must be answered before requirements can be finalized. Bring these to the session.

- [ ] **REQ-PWR-005** — What is the maximum acceptable hot-swap output interruption (ms)? Needs Shaw.
- [ ] **REQ-MOB-004** — What IP rating is required? IP65? IP67? Needs Shaw.
- [ ] **REQ-CHG-004** — Confirm adapter/cable kit approach vs. built-in inputs with Shaw.
- [ ] **REQ-CHG-005** — Confirm BB-2590/BB-5590 charging support is in scope for this delivery; confirm priority (Must vs. Should) and whether the adapter is required by April 30 or a follow-on. *(Shaw explicitly requested this in the 3/27/2026 meeting.)*
- [ ] **US-01 Mission Cycle Duration** — Confirm expected runtime per deployment: is a single V2 case expected to sustain 6 hours, or is multi-case rotation the accepted operational pattern? *(V1 only achieved ~2.7 hrs at full load.)*
- [ ] **Display** — Confirm e-paper vs. LCD with customer (e-paper preferred per HMI-001/002 but verify field ergonomics).
- [ ] **USB-C port count** — Confirm 2 ports sufficient; per-port power split behavior when both in use.
- [ ] **Inverter power** — Confirm 2kW continuous vs. 3kW; peak surge requirement?
- [ ] **Pack connector** — Finalize high-power pack-to-case interface (blind-mate vs. discrete power + signal).
- [ ] **EMCON scope** — Does EMCON kill only BLE or also CAN? Any comms-out requirement?
- [ ] **OTA update path** — USB, BLE (when not in EMCON), or tethered only?
- [ ] **Arctic heat-up time** — Is there a warm-up time requirement before rated output is available at -60°C?

---

## Traceability Summary

| User Story | Requirements | # Open Questions | Links |
|------------|-------------|-----------------|-------|
| US-01 Power & Charge | REQ-PWR-001–006, REQ-CHG-001–005 | 5 | [[ARES/US-01 TACP Operator — Power and Charge]] |
| US-02 Carry & Deploy | REQ-MOB-001–005 | 1 | [[ARES/US-02 Field Operator — Carry and Deploy]] |
| US-03 HMI & Awareness | REQ-HMI-001–005, REQ-COM-001–003 | 1 | [[ARES/US-03 TACP Operator — HMI and Operator Awareness]] |

---

## Related

- [[Meetings/Ares Descoping — Summary]]
- [[Meetings/2026-04-15T11-05-April-15th-2026-stand-up-and-ARES]]
- [[Meetings/2026-04-14T10-45-Post-stand-up-Darren-talk]]
- Linear: [ARES Case V2 Project](https://linear.app/safire/project/ares-case-v2)
- Google Drive: [ARES Architecture CONOP](https://docs.google.com/document/d/1fC3zgq_m0ZLectuoVEIIm2yL5Sl6YsVE-L3Lu567MW0)
- Google Drive: [ARES Hardware Summary](https://docs.google.com/document/d/1em4kayyewcoLrRFYAyjwsDaqcBrbTyaitVUb6NEhOxw)
# How This Document Works

> [!note] Source Evidence Index
> All claims in this document have been traced to primary source materials (Notion, Google Drive, meeting transcripts). See [[ARES/ARES Claims — Source Evidence Index]] for the full map: customer-confirmed vs. internally agreed vs. Safire-authored vs. unconfirmed. Use that document to back up any claim in Friday's session.

# Open Questions for Friday's Working Session
- [ ] **REQ-PWR-003 — Nett Warrior interface (4 sub-questions, all need Shaw)** — This requirement is currently untestable as written. Must close before lockdown:
  1. **What EUD does 3rd ASOS run?** (Samsung Galaxy tactical edition, Panasonic Toughpad, or other) — the physical connector depends entirely on the device.
  2. **Power-only or power + data?** The ARES Hardware Summary states "data is accessible via Nett Warrior for integration with ATAK/EUDs." If ARES telemetry on the ATAK screen is in scope for V2, that is new firmware work not captured in any current Linear ticket.
  3. **What connector PN, voltage, and current?** Match the harness 3rd ASOS already uses in the field — confirm with Shaw rather than selecting independently.
  4. **Does the NW port stay live during Blackout mode?** Almost certainly yes (power ≠ light discipline) but must be stated explicitly in the requirement to be testable.
