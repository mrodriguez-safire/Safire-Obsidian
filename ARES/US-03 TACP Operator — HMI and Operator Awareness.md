---
title: US-03 — TACP Operator — HMI & Operator Awareness in Contested Environments
date: 2026-04-15
type: user-story
status: draft
version: 0.1
story-id: US-03
project: ARES Case V2
tags:
  - ares
  - user-story
  - case-v2
  - persona
  - tacp
  - hmi
  - blackout
  - emcon
  - firmware
  - requirements
  - 3rd-asos
related:
  - "[[Planning/ARES Case V2 — Requirements Structure]]"
  - "[[ARES/US-01 TACP Operator — Power and Charge]]"
  - "[[ARES/US-02 Field Operator — Carry and Deploy]]"
  - "[[Meetings/Ares Descoping — Summary]]"
  - "[[Meetings/2026-04-15T11-05-April-15th-2026-stand-up-and-ARES]]"
---

# US-03 — TACP Operator: HMI & Operator Awareness in Contested Environments

**ARES product hub:** [[Planning/ARES Case V2 — Requirements Structure]]

**Persona:** TACP Operator (Senior / Night Operations)
**Scenario:** 3rd ASOS — Night operation, contested environment, EMCON conditions, no visible light permitted
**Scope:** Pre-mission status check → EMCON activation → fault detection without light/RF → pack state awareness in near-darkness
**Depends on:** US-01 (case powered and running); US-02 (case deployed to position)

| Field | Value |
|---|---|
| Story ID | US-03 |
| Version | 0.1 — DRAFT |
| Persona | Senior TACP Operator |
| Scenario | Night launch, contested environment, full EMCON, <1 lux ambient |
| Critical Constraint | Zero visible light emission; zero RF emission during operations |
| Success Criterion | Operator can check battery state, manage outputs, and respond to faults without emitting light or RF at any point |
| Author | Mario Rodriguez |

---

## 1. Context & Assumptions

| Parameter | Value | Notes |
|---|---|---|
| Lighting | <1 lux ambient — no moon, no artificial light permitted | Any light emission = potential position compromise |
| RF environment | Full EMCON — no BLE, no wireless, no RF of any kind during operation | EMCON is a hard requirement, not advisory |
| Operator posture | On-mission, high cognitive load; may be on radio simultaneously | Cannot dedicate full attention to power management |
| Glove usage | Standard cold-weather or tactical gloves assumed | Touch controls are unacceptable |
| Fault response window | Operator may be unable to respond immediately | Case must not fail loudly or visibly when a fault occurs |
| EOS connectivity | Not assumed during EMCON | EOS integration is for base/non-EMCON use |
| Pack state frequency | Operator checks SoC approximately once per hour during mission | Check must be instantaneous — <5 seconds |
| Failure consequence | Power failure during active CAS call = mission-critical failure | Zero tolerance for unexpected shutdowns |

---

## 2. Persona

**Who:** Chief Warrant Officer Chen, a senior JTAC with 3rd ASOS and multiple combat deployments. He has operated in denied environments where an IR signature or a phone screen got people killed. He does not take EMCON lightly. He has specific, non-negotiable requirements for any piece of equipment he will use on a night launch: it does not glow, it does not chirp, it does not broadcast, and it does not require a flashlight to operate.

He has used the V1 case. He liked the power. He did not like the display choices available. He is watching closely to see if V2 gets it right.

**Motivation:** Maintain position security at all times. Know the state of his power source without compromising his team. Have complete control over what the case emits — light, sound, RF — via physical controls he can operate by feel in complete darkness.

**Core need:** A case that is invisible and silent when he needs it to be, and informative when he has a moment to check it — all without requiring a phone, a flashlight, or software.

**Key metric:** Zero light emissions in blackout mode. Zero RF emissions in EMCON mode. SoC readable in <1 lux. Controls operable by touch alone.

**Does NOT care about:** CAN bus details, firmware build numbers, BLE protocol specs, EOS dashboard aesthetics.

---

## 3. The User Story — Narrative

### PHASE 1 — PRE-MISSION STATUS CHECK (T-minus 30 minutes, low-light)

Chen does his final checks before the team moves. He has a small red-light headlamp — barely enough to read by. He glances at the case display: Pack 1 at 91%, Pack 2 at 89%. Temperature: within range. No fault indicators. He needs 5 seconds. He gets it in 3.

He notes the hard switch for Blackout mode on the case panel. Currently in the default (display active) position. He will flip it when they move.

---

### PHASE 2 — MOVEMENT & EMCON ACTIVATION (T-minus 10 minutes)

The team is moving to the launch position. Chen flips two switches on the case before they step off: Blackout (kills all light) and EMCON (kills all RF). Both are hard physical switches — large, indexed, impossible to activate by accident.

The e-paper display goes dark. Not blank — the last reading is still printed on the display, physically, because that is what e-paper does. He can read it with a red light if he needs to. But there is no backlight. No glow. Nothing visible from more than arm's reach even with NVGs.

The BLE module is now hardware-disabled. There is no firmware path that can re-enable it without flipping that switch. Chen knows this. He trusts it because it is hardware, not software.

---

### PHASE 3 — ACTIVE MISSION: DARKNESS AND SILENCE (T+0 to T+4 hours)

Full darkness. The case is running. Ghost's radio is up. The case is invisible — no indicators, no LEDs, no status lights. Just power flowing through cables in the dark.

At T+1h, Chen wants to check pack state. He does not use a flashlight. He walks to the case by feel, finds the display with his hand. He tilts it toward the faint ambient IR glow from a distant source — enough for his NVG-equipped eye to catch the e-paper text. Pack 1: 67%. Pack 2: 71%. Good for another 2+ hours. He walks back without lighting anything.

At T+2.5h, the case detects a fault on Pack 1 — current draw anomaly. The firmware logs it. The case does not beep. The case does not flash. It does not emit anything. What it does: at the next time Chen physically checks the display, there is a fault icon visible on the e-paper, silent and persistent, waiting for him to see it. He checks at T+2h45m, sees the indicator, identifies Pack 1 as the source, and swaps it out. The fault was not an emergency — early warning, not a shutdown. He handled it on his timeline, not the case's.

---

### PHASE 4 — EMCON STAND-DOWN & POST-MISSION (T+4 hours)

Mission complete. Stand-down from EMCON. Chen flips both switches back: Blackout off, EMCON off. The display reactivates immediately — current SoC, no warm-up, no reboot. The BLE module comes back online. EOS would show the case if anyone were watching.

He does a quick post-mission check: SoC, fault log, cycle count. Everything accessible from the display. He does not need a laptop.

He hands the case back to Rivera. It is ready for the next deployment.

---

## 4. Derived Requirements

### 4.1 Display — Passive & Readable

| ID | Requirement | Type |
|---|---|---|
| FR-28 | The case shall display battery state-of-charge (SoC) for each installed pack using a display technology that requires no active backlight or power to retain the last-shown state | FR |
| FR-29 | The display shall be readable in ambient illumination of <1 lux with the aid of a low-intensity red-spectrum light source (headlamp) | FR |
| FR-30 | The display shall show at minimum: per-pack SoC (%), system temperature status, active fault indicator, and output enable state | FR |
| NFR-03 | Display update latency shall be ≤[TBD] seconds after a state change (pack swap, fault event) | NFR |

### 4.2 Blackout Mode

| ID | Requirement | Type |
|---|---|---|
| FR-31 | The case shall include a dedicated hardware Blackout switch that disables all active light emissions from the case enclosure | FR |
| FR-32 | In Blackout mode, the e-paper display shall retain its last-written state without consuming power | FR |
| FR-33 | In Blackout mode, no indicator LEDs, status lights, or display backlights shall be active | FR |
| FR-34 | Blackout mode shall be activated and deactivated via a physical switch only — no software path shall override it | FR |
| NFR-04 | Blackout switch shall be operable by touch while wearing cold-weather gloves, distinguishable by position or texture from adjacent controls | NFR |

### 4.3 EMCON Mode

| ID | Requirement | Type |
|---|---|---|
| FR-35 | The case shall include a dedicated hardware EMCON switch that disables all RF emissions from the case | FR |
| FR-36 | In EMCON mode, BLE and all other wireless communication modules shall be hardware-disabled; no firmware execution path shall re-enable them | FR |
| FR-37 | EMCON mode shall be activated and deactivated via a physical switch only | FR |
| FR-38 | Transition from EMCON to active (switch flip) shall restore RF communication capability within [TBD] seconds without reboot | FR |
| NFR-05 | EMCON switch shall be physically distinct from Blackout switch — different location, texture, or indexing | NFR |

### 4.4 Physical Controls

| ID | Requirement | Type |
|---|---|---|
| FR-39 | All primary operational controls (power on/off, output enable, Blackout, EMCON) shall be implemented as hard physical switches — not capacitive, touch-sensitive, or soft-key | FR |
| FR-40 | Switches shall be recessed, guarded, or indexed to prevent accidental actuation during transport or contact | FR |

### 4.5 Fault Handling & Notification

| ID | Requirement | Type |
|---|---|---|
| FR-41 | The case shall detect and log fault conditions (over-current, over-temperature, pack communication loss, voltage out-of-range) | FR |
| FR-42 | Fault notification shall be visible on the e-paper display as a persistent indicator without requiring any active illumination | FR |
| FR-43 | The case shall not emit audible, visible, or RF signals as a fault notification during EMCON or Blackout mode | FR |
| FR-44 | The case shall distinguish between warning-level faults (operation continues, action recommended) and critical faults (output disabled for safety) | FR |

### 4.6 Pack Communications & Case Coordinator

| ID | Requirement | Type |
|---|---|---|
| FR-45 | Each installed battery pack shall report SoC, voltage, current, and temperature to the case coordinator via CAN bus at a defined polling interval | FR |
| FR-46 | The case coordinator shall uniquely address each pack by physical slot position | FR |
| FR-47 | Pack identification shall be determined by hardware (connector pin encoding or equivalent) — not by firmware assignment at boot | FR |
| FR-48 | The case shall continue to operate and display available energy state if one pack is removed or loses CAN communication | FR |

### 4.7 EOS Integration

| ID | Requirement | Type |
|---|---|---|
| FR-49 | The case shall support EOS integration for remote energy monitoring when not in EMCON mode | FR |
| FR-50 | EOS integration shall be non-essential to local case operation — the case shall function fully without an EOS connection | FR |

---

## 5. Acceptance Criteria

| AC# | Criterion | How Verified |
|---|---|---|
| AC-16 | Display shows per-pack SoC, temperature status, fault indicator, and output state — readable with red headlamp at <1 lux | Light-controlled readability test |
| AC-17 | Blackout switch disables all case light emissions; lux meter at 1m reads 0 in Blackout mode | Lux meter test in dark room |
| AC-18 | E-paper display retains last state in Blackout mode with no power consumed by display | Power meter on display rail in Blackout mode |
| AC-19 | EMCON switch triggers hardware BLE disable; RF spectrum analyzer shows no emissions | Spectrum analyzer test, 2.4 GHz band |
| AC-20 | All switches operable by single-hand, gloved operation without visual confirmation | Gloved operator test in low-light condition |
| AC-21 | Fault event (injected over-current) generates persistent display indicator; no audio or RF signal emitted | Fault injection test in EMCON + Blackout mode simultaneously |
| AC-22 | Case coordinator correctly identifies Pack 1 vs Pack 2 by slot position with 100% accuracy across 10 insertion sequences | Automated CAN address verification test |
| AC-23 | Case operates nominally (power output sustained) with Pack 2 removed and CAN communication lost | Single-pack operation test |
| AC-24 | EMCON → Active transition restores BLE within [TBD] seconds, no reboot required | Timed transition test with BLE scanner |

---

## 6. Open Questions

| # | Question | Impact | Owner |
|---|---|---|---|
| UQ-13 | Does EMCON mode apply to CAN bus as well, or only RF (BLE)? CAN is wired — likely excluded, but confirm | FR-36, FR-45 | Shaw / 3rd ASOS |
| UQ-14 | Is an audible fault notification (beep) acceptable when NOT in EMCON/Blackout mode, or always silent? | FR-43 | Shaw / 3rd ASOS |
| UQ-15 | What is the acceptable display update latency after a pack swap? Immediate? Within 5 seconds? | NFR-03 | Engineering |
| UQ-16 | Should fault history be accessible from the display, or only visible to EOS / connected device? | FR-42, FR-49 | Shaw / Product |
| UQ-17 | Can the operator override a critical fault (resume output) from the case itself, or only via EOS? | FR-44 | Shaw / 3rd ASOS |
| UQ-18 | What is the OTA firmware update path — USB tethered only, or BLE when not in EMCON? | FR-49, REQ-COM-004 | Engineering |
| UQ-19 | Does EOS need to log EMCON state transitions (when did the case go dark and come back)? | FR-49, FR-50 | EOS / Product |

---

## 7. Traceability

| Story Req | Requirements Structure | Linear Ticket (Mario) |
|---|---|---|
| FR-28, FR-29, FR-30 | REQ-HMI-001 | SAF-49 (UI) — e-paper display driver + SoC rendering |
| FR-31, FR-32, FR-33, FR-34 | REQ-HMI-002 | SAF-50 (Night Watch / Blackout) |
| FR-35, FR-36, FR-37, FR-38 | REQ-HMI-003 | SAF-53 (Communications) — EMCON kill switch integration |
| FR-39, FR-40 | REQ-HMI-004 | Mechanical (Justin — SAF-166, SAF-171) |
| FR-41, FR-42, FR-43, FR-44 | REQ-HMI-005 | SAF-57 (Fault Handling) |
| FR-45, FR-46, FR-47, FR-48 | REQ-COM-001, REQ-COM-002 | SAF-52 (Case Coordinator), SAF-59 (Temp/volt/current monitoring) |
| FR-49, FR-50 | REQ-COM-003 | SAF-55 (EOS firmware integration) |
