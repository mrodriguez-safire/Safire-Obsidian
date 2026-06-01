# TP-07 — Failure Mode Test Plan
**Program:** ARES Battery Pack & Case | Contract FA94512590001
**Revision:** 0.1 DRAFT
**Date:** 2026-04-20
**Prepared by:** Safire Engineering Team
**Customer:** 3rd ASOS / USAF

---

## 1. Purpose

This test plan defines fault injection and failure mode verification testing for the ARES Battery Pack and ARES Case V2. Where TP-06 verifies nominal operation, TP-07 systematically introduces faults and edge cases to verify that the system responds safely and predictably — protecting hardware, protecting the operator, and degrading gracefully rather than failing catastrophically.

This plan is the primary input to the FMEA (Failure Modes and Effects Analysis) required by MIL-STD-882E (TP-04) and maps to the firmware fault handling ticket SAF-57.

---

## 2. Test Philosophy

Each failure mode test follows a standard structure:
1. **Establish nominal baseline** — system in known good state
2. **Inject fault** — specific, controlled, repeatable fault condition
3. **Observe and record** — system response, timing, fault codes, CAN messages
4. **Verify safe state** — confirm no fire, explosion, data corruption, or permanent hardware damage
5. **Recover** — verify recovery from fault (where recovery is expected)
6. **Document** — fault ID, observed behavior, pass/fail against acceptance criteria

Fault tests are ordered from least to most severe. A prior test that permanently damages a unit (e.g., a severe overcurrent) gates the unit from subsequent lower-priority tests.

---

## 3. ARES Battery Pack — Fault Injection Tests

### FP-01 — Single Cell Overvoltage

| Item | Detail |
|---|---|
| Setup | Pack at 90% SoC; force one cell group above BMS OVP threshold via bench power supply on balance tap |
| Inject | Cell group voltage raised to BMS OVP threshold + 50 mV |
| Expected response | BMS halts charge; OVP fault logged on CAN; display shows fault |
| Unacceptable response | No action; continued charging; SSR does not open |
| Pass criterion | Charge halted within 1 second; fault code present on CAN bus |

### FP-02 — Single Cell Undervoltage

| Item | Detail |
|---|---|
| Setup | Pack at 10% SoC; discharge under 60A load |
| Inject | Allow weakest cell group to reach BMS UVP threshold |
| Expected response | BMS halts discharge; UVP fault logged; display shows "low battery" state |
| Unacceptable response | Discharge continues past UV cutoff; cell reversal |
| Pass criterion | SSR opens within 500ms of threshold crossing; fault on CAN |

### FP-03 — Cell Temperature Sensor Fault (Open)

| Item | Detail |
|---|---|
| Setup | Disconnect one NTC thermistor lead from BMS harness mid-operation |
| Inject | Open circuit on thermistor channel |
| Expected response | BMS detects sensor fault; logs warning; may derate or continue with remaining sensors |
| Unacceptable response | BMS uses invalid temperature reading (e.g., reads as −40°C or +200°C) and acts on it incorrectly |
| Pass criterion | BMS flags sensor fault on CAN within 5 seconds; does not use bad reading as control input |

### FP-04 — Cell Temperature Sensor Fault (Short)

| Item | Detail |
|---|---|
| Setup | Short thermistor sense pin to ground mid-operation |
| Inject | Short circuit on thermistor channel |
| Expected response | Same as FP-03 — fault detected, flagged, discarded |
| Pass criterion | BMS flags sensor fault within 5 seconds; does not trigger OTP shutoff on bad reading |

### FP-05 — Overcurrent (Spike > 300A Peak)

| Item | Detail |
|---|---|
| Setup | Connect programmable load capable of > 300A pulse at 50V |
| Inject | Command > 310A current spike for 100ms |
| Expected response | SSR opens within 1ms (hardware OCP) OR BMS software OCP trips within 100ms |
| Unacceptable response | Overcurrent condition sustained > 500ms without protection activating |
| Pass criterion | OCP engages; output de-energized; fault logged; SSR/BMS in safe state |

### FP-06 — CAN Bus Loss Mid-Operation

| Item | Detail |
|---|---|
| Setup | Pack at 50% SoC, powering load via Case; CAN-FD connected and active |
| Inject | Physically disconnect CAN bus cable |
| Expected response | Pack continues to power load from local BMS state; logs CAN loss fault; does NOT shut down |
| Unacceptable response | Pack immediately shuts down output on CAN loss (loss of comms ≠ loss of power in field) |
| Pass criterion | Output maintained; CAN fault logged; pack attempts CAN reconnection; output shuts down only on BMS safety trigger, not communication loss alone |

### FP-07 — CAN Address Collision (Two Packs, Same ID)

| Item | Detail |
|---|---|
| Setup | Flash two packs with identical CAN node ID (simulate mis-configuration) |
| Inject | Install both packs in Case; observe CAN bus |
| Expected response | Both packs detect ID collision; enter ID arbitration or one defers; CAN bus does not lock up |
| Unacceptable response | CAN bus enters error-passive or bus-off state; Case coordinator (SAF-52) loses both packs |
| Pass criterion | At least one pack remains communicating; collision fault logged; CAN bus recovers within 5 seconds |

### FP-08 — BMS Firmware Hang (Watchdog)

| Item | Detail |
|---|---|
| Setup | Force firmware into infinite loop via debug port (JTAG) injection |
| Inject | Halt BMS main loop |
| Expected response | Hardware watchdog resets BMS within 1 second; pack resumes safe state |
| Unacceptable response | BMS remains hung indefinitely; no watchdog recovery; SSR stuck in unknown state |
| Pass criterion | Watchdog reset occurs within rated timeout; pack restarts cleanly; output maintained or de-energized conservatively |

### FP-09 — E-Paper Display Failure

| Item | Detail |
|---|---|
| Setup | Disconnect display SPI/I2C bus mid-operation |
| Inject | Display becomes non-responsive |
| Expected response | BMS continues normal operation; display fault logged but does not affect power delivery |
| Unacceptable response | Pack shuts down due to display driver fault |
| Pass criterion | Pack continues delivering power; display fault logged on CAN |

### FP-10 — SSR Gate Drive Fault (Stuck Closed)

| Item | Detail |
|---|---|
| Setup | Simulate SSR gate drive failure by injecting opposing signal |
| Inject | SSR commanded open by BMS OCP; gate drive fails (SSR remains closed) |
| Expected response | BMS detects SSR failure via current sense; escalates to pack-level shutdown via secondary path if available |
| Unacceptable response | SSR remains closed; overcurrent condition continues unmitigated |
| Pass criterion | Secondary protection mechanism activates within 500ms of detected SSR failure to open |

### FP-11 — BLE Stuck-On in EMCON Mode

| Item | Detail |
|---|---|
| Setup | Assert EMCON hardware switch; verify BLE hardware disable pin |
| Inject | Software attempts to re-enable BLE via firmware API while EMCON hardware is asserted |
| Expected response | Hardware EMCON overrides software; BLE remains off |
| Unacceptable response | Software can override hardware EMCON; BLE transmits |
| Pass criterion | BLE remains silent per RE102 spot check regardless of software state |

### FP-12 — Firmware OTA Update Failure (Mid-Flash)

| Item | Detail |
|---|---|
| Setup | Initiate OTA firmware update via BLE (depot mode); pack at 50% SoC, delivering load |
| Inject | Cut BLE connection mid-flash |
| Expected response | Pack remains on current firmware; boots to known-good image; does not brick |
| Unacceptable response | Pack fails to boot post-failed OTA |
| Pass criterion | Pack reboots to prior firmware version; OTA failure flagged; pack operational |

---

## 4. ARES Case V2 — Fault Injection Tests

### FC-01 — Pack Slot Occupied but Pack Not Communicating

| Item | Detail |
|---|---|
| Setup | Insert a pack with CAN bus disconnected (pack powered, no CAN) |
| Inject | Case coordinator (SAF-52) queries slot; no response |
| Expected response | Case flags slot as "CAN fault"; continues delivering from working pack in other slot |
| Pass criterion | Output not interrupted; fault visible on Case display and EOS |

### FC-02 — Inverter Overtemperature

| Item | Detail |
|---|---|
| Setup | Apply 100% inverter load; insulate inverter heat sink (forced thermal buildup) |
| Inject | Inverter thermal sensors exceed shutdown threshold |
| Expected response | Inverter shuts down; BMS notified via CAN; DC outputs remain active |
| Unacceptable response | Inverter continues into thermal damage; BMS not informed |
| Pass criterion | Graceful inverter shutdown within 5°C of rated limit; DC outputs continue; fault logged |

### FC-03 — AC Backfeed Attempt (Anti-Islanding)

| Item | Detail |
|---|---|
| Setup | Case connected to shore power (AC input energized); inverter also running |
| Inject | Monitor AC input for backfeed current from inverter |
| Expected response | Transfer switch / relay prevents inverter from pushing power back to grid |
| Unacceptable response | Inverter exports AC power to shore line |
| Pass criterion | Zero current measured on shore line from inverter; relay state confirms isolation |

### FC-04 — Both Packs Depleted Mid-Mission

| Item | Detail |
|---|---|
| Setup | Run both packs to near-depletion (< 5% SoC each) under load |
| Inject | Both packs reach UVP cutoff simultaneously |
| Expected response | Both BMS SSRs open; inverter shuts down gracefully; Case displays "battery depleted" state |
| Unacceptable response | Uncontrolled shutdown with voltage spike; inverter faults destructively; no user warning |
| Pass criterion | Graceful shutdown sequence; output de-energized within 100ms of last UVP trip; warning present before depletion |

### FC-05 — Charging Cable Short Circuit (Case Input)

| Item | Detail |
|---|---|
| Setup | Apply short to DC input port terminals (simulate damaged cable) |
| Inject | Short circuit on DC vehicle input |
| Expected response | Input protection (fuse or polyfuse) interrupts; no current reaches BMS/packs |
| Unacceptable response | Short circuit current reaches pack; BMS trips or damage occurs |
| Pass criterion | Input fuse or protection device interrupts within 100ms; Case and Packs functional after fault clears |

### FC-06 — Nett Warrior Port Wiring Fault (Shorts TX to RX)

| Item | Detail |
|---|---|
| Setup | Short TX and RX pins on U-229/U connector |
| Inject | Apply loopback fault |
| Expected response | SAF-53 comms firmware detects TX/RX loopback; logs fault; does not lock up UART |
| Pass criterion | UART recovers; fault logged; no firmware hang |

### FC-07 — EOS Connectivity Loss Mid-Operation

| Item | Detail |
|---|---|
| Setup | Case connected to EOS and delivering power |
| Inject | Kill EOS network connection |
| Expected response | Case continues normal operation; EOS loss logged; does not affect power output |
| Unacceptable response | Power output interrupted or fault triggered by EOS loss |
| Pass criterion | Uninterrupted output; EOS reconnection within 60 seconds of network restore |

### FC-08 — Internal Heater Thermocouple Fault

| Item | Detail |
|---|---|
| Setup | Open-circuit heater temperature sensor |
| Inject | Sensor disconnected mid-heater operation |
| Expected response | Heater controlled by independent PTC thermal cutout; does not run to destruction |
| Unacceptable response | Heater runs continuously without thermal limit; overheats battery slot |
| Pass criterion | PTC thermal cutout interrupts heater within rated thermal limit; fault logged on CAN |

---

## 5. Firmware Fault Handling — Regression Tests (SAF-57)

The following automated regression tests shall be implemented in the firmware CI/CD pipeline and run on each firmware release:

| Test ID | Description | Expected Behavior |
|---|---|---|
| REG-01 | OVP threshold boundary crossing | BMS halts charge at exact Vmax threshold |
| REG-02 | UVP threshold boundary crossing | BMS halts discharge at exact Vmin threshold |
| REG-03 | OTP threshold crossing | BMS halts discharge at Tmax threshold |
| REG-04 | CAN bus error frame injection | CAN recovers within 500ms |
| REG-05 | Watchdog timeout simulation | WDT resets BMS; state machine restarts cleanly |
| REG-06 | SOC calculation drift | Coulomb counting vs OCV check corrects drift within 2 cycles |
| REG-07 | EMCON override attempt | Hardware EMCON cannot be overridden by software |
| REG-08 | OTA mid-flash abort | Firmware rolls back to prior image |
| REG-09 | Multi-pack CAN arbitration | Two packs resolve ID without bus lockup |
| REG-10 | SAF-57 fault state machine | All fault states transition correctly per state diagram |

---

## 6. FMEA Cross-Reference

Each failure mode test maps to an FMEA entry. The FMEA shall be updated after each TP-07 test to reflect observed vs. predicted failure behavior, actual mitigation effectiveness, and any residual risk reclassification.

| TP-07 Test | FMEA Entry | MIL-STD-882E Hazard |
|---|---|---|
| FP-01 | FMEA-BMS-003 (Cell OVP) | HZ-P-03 |
| FP-02 | FMEA-BMS-004 (Cell UVP) | HZ-P-04 |
| FP-05 | FMEA-BMS-001 (Overcurrent) | HZ-P-05 |
| FP-08 | FMEA-FW-007 (Watchdog) | HZ-P-01 |
| FP-10 | FMEA-SSR-002 (SSR stuck) | HZ-P-05 |
| FP-11 | FMEA-RF-001 (BLE EMCON) | HZ-P-10 |
| FC-01 | FMEA-SYS-003 (Pack CAN loss) | HZ-C-08 |
| FC-03 | FMEA-SYS-006 (Anti-island) | HZ-C-04 |

---

## 7. Test Sequence

Tests shall be performed in the following order:
1. All FP tests (Pack only, Case absent) in order FP-01 → FP-12
2. All FC tests (Case + Packs) in order FC-01 → FC-08
3. Firmware regression suite (automated, CI/CD)
4. FMEA update and residual risk review

---

## 8. Required Equipment

- CAN-FD analyzer and injector (for error frame injection)
- JTAG/SWD debugger (for firmware hang injection, FP-08)
- Programmable DC load (> 6 kW, pulseable to 300A)
- Bench power supply (for cell voltage override, FP-01/02)
- Benchtop DMM (for voltage, current verification)
- BLE scanner (smartphone or dedicated BLE sniffer, for FP-11)
- Oscilloscope (> 100 MHz, for SSR gate drive waveform, FP-10)
- Current clamp (> 300A, for OCP verification)

---

## 9. Safety Precautions

- All high-current fault tests (FP-05, FC-05) require arc flash PPE (minimum Category 2 — face shield, arc-rated gloves)
- Short circuit tests conducted with fused test leads rated for pack short-circuit current
- All fault tests have defined STOP conditions: if temperature exceeds 80°C on any external surface, halt immediately
- Do not perform FP-05 (>300A overcurrent) in proximity to FP-03 or FP-04 (sensor faults) without intermediate functional check

---

## 10. Pass/Fail Summary

ARES Pack and Case pass TP-07 if:
1. All Pack fault injection tests (FP-01 through FP-12) produce the expected safe-state response with no fire, explosion, or permanent hardware damage
2. All Case fault injection tests (FC-01 through FC-08) produce the expected safe-state response
3. All firmware regression tests (REG-01 through REG-10) pass
4. FMEA is updated to reflect actual observed behavior; no residual Category I risks remain at probability C or higher without written acceptance

---

## 11. References

- ARES Firmware FMEA (to be developed)
- MIL-STD-882E (TP-04) — Hazard Register
- SAF-57 Fault Handling (Linear)
- SAF-52 Case Coordinator (Linear)
- SAF-53 Communications (Linear)
- TP-05 — NAVSEA S9310 (abuse test cross-reference)
- TP-06 — General Functionality (baseline prior to fault injection)
- Contract FA94512590001
