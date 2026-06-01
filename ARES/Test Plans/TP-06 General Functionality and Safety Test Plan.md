# TP-06 — General Functionality and Safety Test Plan
**Program:** ARES Battery Pack & Case | Contract FA94512590021
**Revision:** 0.1 DRAFT
**Date:** 2026-04-20
**Prepared by:** Safire Engineering Team
**Customer:** 3rd ASOS / USAF

---

## 1. Purpose

This test plan defines the functional verification and operational safety testing for the ARES Battery Pack (Pack) and ARES Case V2 (Case). Where the preceding test plans (TP-01 through TP-05) address standards-driven environmental and abuse qualification, TP-06 verifies that the system meets its operational requirements under normal field conditions. This is the "does it do what we said it does" test plan — it maps directly to the ARES System Requirements and is the primary acceptance test for each delivered unit.

---

## 2. Scope

### 2.1 Test Articles
| Article | Configuration | Qty |
|---|---|---|
| ARES Battery Pack | Production configuration, 14s6p, fully charged | 3 |
| ARES Case V2 | Production configuration, dual slot, inverter, all ports active | 2 |
| Combined System | Case + 2 Packs | 1 |

### 2.2 Test Environment
All tests in this plan are conducted at ambient conditions (15–35°C, 20–80% RH, sea level) unless otherwise specified. Cold and hot temperature functional checks are covered in TP-01.

---

## 3. ARES Battery Pack — Functional Tests

### 3.1 Power Output — Continuous Discharge

**Objective:** Verify pack delivers rated continuous power to load.

| Test Step | Condition | Pass Criterion |
|---|---|---|
| Apply load: 120A @ ≥ 50V | 60A electronic load | Output voltage ≥ 48V under full load |
| Sustain for 30 minutes | 120A continuous | No BMS fault; temperature within limits; SSR remains closed |
| Verify capacity | Integrate Ah discharged from 100% to cutoff | Measured capacity ≥ 95% of rated (≥ 28.5 Ah for 30 Ah target) |
| Verify current limit (SSR) | Load commanded to 130A | SSR limits output; current does not exceed 130A |

### 3.2 Power Output — Peak Discharge

**Objective:** Verify pack can deliver 300A peak for defined duration.

| Test Step | Condition | Pass Criterion |
|---|---|---|
| Apply peak load: 300A @ 50V | Resistive / programmable load | Output maintained ≥ 48V for ≥ 30 seconds |
| Thermal check | Monitor BMS cell temperatures during peak | Peak cell temperature rise < 15°C above ambient during pulse |
| SSR thermal check | Monitor SSR temperature | SSR temperature < rated junction temp at 300A |

### 3.3 USB-C PD 3.1 Output (240W)

| Test Step | Pass Criterion |
|---|---|
| PD negotiation — 48V/5A (240W) | Port negotiates and delivers ≥ 230W to PD sink |
| Simultaneous dual-port (if 2 ports) | Both ports at rated power simultaneously, no fault |
| PD timeout / disconnect | Port de-energizes within 10s of load disconnect; no OVP on next connect |
| Reverse current blocking | Attempt to source power into USB-C port; no current accepted |

### 3.4 Charging — Standard Charge Cycle

| Test Step | Pass Criterion |
|---|---|
| Begin charge from 0% SoC | Charge current matches CC/CV profile per BMS |
| Charge to 100% SoC | Charge terminates automatically at 100%; no overcharge |
| Charge time | Full charge 0–100% within ±10% of rated charge time |
| Cell balance at full charge | All cell group voltages within 20 mV of each other at EOC |

### 3.5 CAN-FD Communication

| Test Step | Pass Criterion |
|---|---|
| Single pack on CAN bus | Pack broadcasts ID, SoC, SoH, cell voltages, temperatures at ≥ 10 Hz |
| Two packs on CAN bus (in Case) | Both packs broadcast without collision; no CAN error frames |
| Pack slot addressing | Each pack adopts correct slot ID (Slot 1 vs Slot 2) based on hardware ID (TBD per SAF-52) |
| CAN bus error injection | Inject error frame; pack recovers normal CAN operation within 500ms |
| CAN bus disconnect | Pack enters safe state (output remains enabled, fault flag set, no SSR open unless critical) |

### 3.6 E-Paper Display

| Test Step | Pass Criterion |
|---|---|
| SoC display accuracy | Display SoC within ±5% of BMS-reported SoC |
| Persistence (power off) | Display retains last frame with pack fully off (zero power consumption) |
| Update rate | Display updates within 5 seconds of SoC change > 5% |
| Front light (night discipline) | Front light activates on operator input; no white light bleed |
| Display under cold | Display readable at −20°C (E-paper rated) |

### 3.7 EMCON Mode (Hardware RF Disable)

| Test Step | Pass Criterion |
|---|---|
| Activate EMCON switch | BLE radio hardware-disabled within 1 second |
| BLE scan confirms disable | External BLE scanner detects no advertising from pack | 
| CAN-FD continues in EMCON | CAN-FD bus traffic continues normally (EMCON only disables RF) |
| Deactivate EMCON | BLE re-activates within 5 seconds; advertising resumes |

### 3.8 Hot Swap

| Test Step | Pass Criterion |
|---|---|
| Pack A powering 60A load in Case | Output voltage steady; load powered |
| Insert Pack B into Slot 2 (hot) | No output dropout > 100ms; no BMS fault on either pack |
| Remove Pack A (hot) | Output maintained from Pack B; transition < 100ms dropout |
| Swap Pack A for depleted pack | Case coordinator (SAF-52) reports correct SoC for new pack within 10s |

---

## 4. ARES Case V2 — Functional Tests

### 4.1 Inverter Output — 120VAC

| Test Step | Pass Criterion |
|---|---|
| Apply resistive load: 1 kW | Output voltage: 120VAC ±5%, frequency: 60 Hz ±0.5 Hz |
| Apply rated load: 2–3 kW | Output maintained; BMS reports load current; no fault |
| Pure sine wave verification | THD < 5% at rated load (scope or power analyzer) |
| Startup inrush | Apply 5× rated load for 100ms (inrush simulation) | Inverter does not fault; output recovers within 1 second |
| Overload shutdown | Apply 120% rated load for > 10 seconds | Inverter faults and shuts down gracefully; BMS notified via CAN |

### 4.2 AC Input (Shore Power) Charging

| Test Step | Pass Criterion |
|---|---|
| Connect 120VAC/15A shore power | Pack charging initiates at correct rate; no fault |
| Connect 240VAC/20A shore power | Pack charging initiates; global input accepted |
| AC input frequency range | Test at 50 Hz and 60 Hz | Charging accepted at both; no fault |
| Shore power removal (hot disconnect) | Output to DC loads maintained; charge gracefully terminates |

### 4.3 DC Vehicle Input Charging

| Test Step | Pass Criterion |
|---|---|
| 12V vehicle input | Pack charging initiates; correct charge rate for 12V input |
| 24V vehicle input | Pack charging initiates at correct rate |
| 28V military bus input | Pack charging initiates; BMS reports correct rate |
| MPPT solar input | Connect solar panel array; MPPT algorithm engages; charging visible on BMS |
| Input voltage transient | Apply 16V (12V bus load dump) | Case does not fault; continues charging with derating if needed |

### 4.4 Nett Warrior Port

| Test Step | Pass Criterion |
|---|---|
| Physical connector verification | U-229/U connector mates with PRC-117G cable (or specified adapter) |
| Serial communication | Transmit CoT message from Case; receive on external device | Pass (pending protocol confirmation with Shaw — see open items) |
| Baud rate | Verify at 9600 and 115200 (pending Shaw confirmation) | Comms successful at configured rate |
| Port power (if applicable) | Verify correct voltage on PWR pin if Case powers radio | Within spec ±5% |

### 4.5 Thermal Management (Arctic)

| Test Step | Pass Criterion |
|---|---|
| Soak Case to −40°C (per TP-01) | — |
| Power on Case | Case powers on; heaters activate within 60 seconds |
| Heater setpoint | Heater maintains internal temperature > 0°C for Pack slots | Cell temperatures rise above 0°C within 30 minutes |
| Heater power limit | Heater draw < rated power; PTC cutout does not trigger at nominal setpoint | |
| Heater auto-off at temp | Heater de-activates when slot temperature reaches setpoint | No overshoot > +10°C |

### 4.6 Blackout / Night Mode

| Test Step | Pass Criterion |
|---|---|
| Activate blackout mode (SAF-50) | All visible LEDs extinguish; no white-light sources visible at 10 m |
| Display mode in blackout | E-paper or LCD display in night-compatible mode; NVG-safe (< 1 mcd/m² white output) |
| Controls in blackout | Hard switches remain operable by touch alone |
| Output power in blackout | DC and AC outputs continue normally in blackout mode |

### 4.7 EOS Integration (SAF-55)

| Test Step | Pass Criterion |
|---|---|
| Case connects to EOS network | Case visible on EOS dashboard within 60 seconds of connection |
| SoC reported to EOS | EOS displays real-time SoC for both Pack slots, within ±5% of BMS value |
| Fault reported to EOS | Induce BMS fault; confirm fault appears on EOS within 30 seconds |
| EOS remote output control | (If required) Remote enable/disable of AC output via EOS | Output responds within 5 seconds |

---

## 5. Combined System Tests

### 5.1 Full Mission Simulation

**Objective:** Simulate a representative 3rd ASOS TACP field mission power load.

| Load Profile | Duration | Expected behavior |
|---|---|---|
| PRC-117G (transmit, ~50W) + Panasonic Toughbook (65W) + ATAK tablet (30W) | 4 hours | Pack SoC decreases ~20% per hour; no fault |
| Add 120VAC field equipment (500W) via inverter | 2 hours | Total load ~650W; inverter active; BMS manages both packs |
| Solar MPPT recharge during load | 2 hours (parallel) | Net discharge rate reduced by solar input |
| Hot swap one depleted pack mid-mission | 1 event | Output maintained; new pack recognized within 10s |

**Pass Criterion:** Mission completes without fault; all loads powered continuously; total SoC matches expected energy budget ±10%.

### 5.2 Dual-Pack Load Balancing

| Test Step | Pass Criterion |
|---|---|
| 2 packs at different SoC (100% + 50%) in Case | Case coordinator balances discharge proportionally, or discharges high-SoC pack first per policy |
| Monitor per-pack current | No pack exceeds its rated continuous current |
| One pack fault (forced) | Remaining pack takes full load; fault flagged on Case display and CAN |

---

## 6. Operator Interface and Labeling

| Check | Pass Criterion |
|---|---|
| All external connectors labeled | Voltage, current, polarity labels present; legible at arm's length |
| Warning labels | "DANGER — HIGH VOLTAGE" visible on Pack and Case output terminals |
| Weight label | Gross weight of Pack stamped/labeled for safe handling |
| Caution: Li-Ion label | UN transport label and proper shipping name on pack |
| Handle / carry ergonomics | Pack lifts cleanly from ergonomic handle; < 25 lb confirmed by scale |
| Wheels (Case) | Case rolls on flat surface; brakes (if fitted) engage and hold |

---

## 7. Pass/Fail Summary

ARES Pack and Case pass TP-06 if:
1. All power output tests (continuous, peak, USB-C) pass
2. All communication and display tests pass (CAN-FD, BLE, e-paper, EOS)
3. All charging path tests (AC, DC, MPPT) pass
4. All Case functional tests pass (inverter, Nett Warrior, thermal, blackout)
5. Full mission simulation completes without unplanned faults
6. All labeling and operator interface checks pass

---

## 8. References

- ARES System Requirements Document (TBD)
- ARES Pack Firmware Tickets: SAF-49 through SAF-60
- ARES Case V2 Specification
- Contract FA94512590001
- TP-04 — MIL-STD-882E System Safety (SCF verification)
- TP-07 — Failure Mode Test Plan
