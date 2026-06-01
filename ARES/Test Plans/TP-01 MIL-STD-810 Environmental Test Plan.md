# TP-01 — MIL-STD-810 Environmental Test Plan
**Program:** ARES Battery Pack & Case | Contract FA94512590001
**Revision:** 0.1 DRAFT
**Date:** 2026-04-20
**Prepared by:** Safire Engineering Team
**Customer:** 3rd ASOS / USAF

---

## 1. Purpose

This test plan defines the environmental qualification testing procedures for the ARES Battery Pack (Pack) and ARES Case V2 (Case) in accordance with MIL-STD-810H, *Environmental Engineering Considerations and Laboratory Tests*. The objective is to verify that both articles survive and perform within specification across the full range of environmental conditions expected during Air Force ground operations, transport, and storage.

---

## 2. Scope

### 2.1 Test Articles
| Article | Configuration | Qty Required |
|---|---|---|
| ARES Battery Pack | 14s6p Li-Ion, ~1.5–1.91 kWh, production-representative | 3 |
| ARES Case V2 | Dual-slot, 2–3 kW inverter, production-representative | 2 |
| Combined System | Case populated with 2 Packs | 1 |

### 2.2 Applicable Methods
The following MIL-STD-810H methods are required for ARES qualification. Methods are applied at the unit level unless noted.

| Method | Title | ARES Pack | ARES Case V2 |
|---|---|---|---|
| 500.6 | Low Pressure (Altitude) | ✓ | ✓ |
| 501.7 | High Temperature | ✓ | ✓ |
| 502.7 | Low Temperature | ✓ | ✓ |
| 503.7 | Temperature Shock | ✓ | ✓ |
| 504.3 | Contamination by Fluids | ✓ | ✓ |
| 505.6 | Solar Radiation | — | ✓ |
| 506.6 | Rain | — | ✓ |
| 507.6 | Humidity | ✓ | ✓ |
| 509.7 | Salt Fog | ✓ | ✓ |
| 510.7 | Sand and Dust | ✓ | ✓ |
| 512.6 | Immersion | — | ✓ (partial) |
| 514.8 | Vibration | ✓ | ✓ |
| 516.8 | Shock | ✓ | ✓ |
| 522.1 | Ballistic Shock | — | Review |
| 527 | Multi-Exciter Testing | — | TBD |

---

## 3. Test Conditions and Tailoring Rationale

### 3.1 Platform / Use Context
ARES equipment is deployed in TACP/SOCOM ground operations. Relevant platforms include rotary-wing aircraft (CH-47, MH-60), fixed-wing transport (C-130), and ground vehicle (HMMWV, LMTV). Operators carry the Pack in standard MOLLE ruck configurations.

### 3.2 Temperature Tailoring
Per the ARES Case V2 specification:
- Operating temperature: **−60°C to +60°C**
- Storage temperature: **−60°C to +88°C**

These bounds drive Method 501/502 category selection beyond standard Category A1 or A3. Test temperatures shall be derived from hot-dry (Category A1) and cold (Category C2) climatic data combined with the contract specification extremes. The −60°C lower bound is customer-mandated for Arctic operations.

---

## 4. Test Matrix

### Method 500.6 — Low Pressure (Altitude)
**Objective:** Verify no arcing, outgassing, or insulation failure at altitude.

| Parameter | Value |
|---|---|
| Test altitude | 15,000 ft (4,572 m) operational; 40,000 ft (12,192 m) air transport |
| Pressure — operational | 57.2 kPa |
| Pressure — transport | 18.8 kPa |
| Duration — operational | 2 hours, powered ON, 50% load |
| Duration — transport | 2 hours, powered OFF |

**Pass Criteria:**
- No arcing, corona, or dielectric breakdown
- No electrolyte venting or cell swelling
- BMS reports no faults after altitude exposure
- Full functional check passes post-test

---

### Method 501.7 — High Temperature
**Objective:** Verify operation and storage survivability at high temperature.

| Procedure | Temp | Duration | Article State |
|---|---|---|---|
| Storage (Proc I) | +71°C | 4 hours | Powered OFF, 50% SoC |
| Operational (Proc II) | +60°C | 2 hours | Powered ON, 50% continuous load |

**Pass Criteria:**
- No thermal runaway or venting events
- Output voltage within ±2% of nominal at end of soak
- BMS temperatures within rated limits
- Enclosure distortion < 2 mm
- Full functional check passes post-test

---

### Method 502.7 — Low Temperature
**Objective:** Verify operation and storage survivability at low temperature.

| Procedure | Temp | Duration | Article State |
|---|---|---|---|
| Storage (Proc I) | −60°C | 4 hours | Powered OFF, 50% SoC |
| Operational (Proc II) | −40°C | 2 hours | Powered ON, 25% load (derate expected) |
| Start-up at cold (Proc III) | −40°C | Soak 2 hr then start | Cold start |

**Notes:**
- Internal heater operation (Case V2 spec) shall be verified during Proc III
- Capacity derating at cold temperatures shall be recorded and compared against datasheet predictions
- CAN-FD communication integrity shall be verified at cold temperature

**Pass Criteria:**
- Unit powers on and communicates over CAN-FD at −40°C
- Internal heaters activate within 60 seconds at −40°C (Case)
- No cracking of connectors, seals, or enclosure
- Full functional check passes post-test (at ambient)

---

### Method 503.7 — Temperature Shock
**Objective:** Verify survivability through rapid temperature transitions.

| Parameter | Value |
|---|---|
| Temperature range | −40°C ↔ +71°C |
| Transfer time | < 1 minute |
| Number of cycles | 3 cycles minimum |
| Soak duration each extreme | 1 hour |
| Article state | Powered OFF; post-test functional check powered ON |

**Pass Criteria:**
- No cracking, delamination, or seal failure visible on inspection
- No electrolyte leakage
- Full functional check passes post-test

---

### Method 507.6 — Humidity
**Objective:** Verify that moisture ingress does not degrade insulation or cause corrosion.

| Parameter | Value |
|---|---|
| Temperature | +30°C to +60°C cycling |
| Relative humidity | 95% RH |
| Duration | 240 hours (10 days) |
| Cycles | Per Table 507.6-III |

**Pass Criteria:**
- Insulation resistance > 10 MΩ (500 VDC Megger, post-test, pre-dry-out)
- No corrosion of terminals or connector pins
- BMS reports no ground faults
- Full functional check passes post-test

---

### Method 509.7 — Salt Fog
**Objective:** Verify corrosion resistance on external surfaces and exposed connectors.

| Parameter | Value |
|---|---|
| Solution | 5% NaCl by weight |
| Temperature | +35°C |
| Exposure duration | 48 hours continuous |
| Article state | Powered OFF |

**Pass Criteria:**
- No base metal corrosion on structural components after 24-hour dry-out
- Connector retention and mating forces within spec
- No degradation of latch or locking mechanisms
- Full functional check passes post-test

---

### Method 510.7 — Sand and Dust
**Objective:** Verify that wind-blown particulates do not enter the enclosure or jam mechanisms.

| Procedure | Particle size | Velocity | Duration |
|---|---|---|---|
| Dust (Proc I) | < 150 μm | 1.5–8.9 m/s | 6 hours |
| Sand (Proc II) | 150–850 μm | 18–29 m/s | 90 minutes |

**Pass Criteria:**
- No ingress of dust into Pack or Case interior (visual inspection post-test)
- Connectors mate and unmate without obstruction
- Cooling paths (if any) not occluded > 20%
- Full functional check passes post-test

---

### Method 506.6 — Rain (Case V2 only)
**Objective:** Verify rain protection for the ARES Case V2 during outdoor operations.

| Parameter | Value |
|---|---|
| Rainfall rate | 1.7 mm/min |
| Duration | 30 minutes per face |
| Faces tested | Top, front, back, sides |
| Article state | Powered ON, nominal load |

**Pass Criteria:**
- No water ingress to interior
- No nuisance faults or shutdowns during exposure
- BMS and inverter functional after exposure

---

### Method 514.8 — Vibration
**Objective:** Verify structural and functional integrity under transportation and operational vibration profiles.

| Profile | Description | Duration |
|---|---|---|
| General Road Transport (Cat 4) | Random, PSD per Table 514.8-II | 1 hour/axis, 3 axes |
| Rotary Wing (CH-47 / MH-60) | Per Table 514.8-III platform data | Per method |
| Fixed Wing (C-130) | Per Table 514.8-IV | Per method |
| Foot-mobile / ruck carry | Broadband random 5–500 Hz | 1 hour/axis |

**Notes:**
- Pack to be tested at 100% SoC (max energy, worst-case structural load)
- Cell tab and bus bar connections to be inspected post-test via internal disassembly of a sacrificial unit
- CAN-FD communication monitored continuously during vibration on one unit

**Pass Criteria:**
- No visible structural damage to enclosure, handle, or connectors post-test
- No cell movement inside pack (internal inspection of sacrificial unit)
- CAN-FD link maintained with <0.1% error rate during test
- Full functional check passes post-test

---

### Method 516.8 — Shock
**Objective:** Verify survival of handling and operational shock events.

| Test | Waveform | Peak G | Duration | Axes | Shocks |
|---|---|---|---|---|---|
| Functional Shock (Proc I) | Half-sine | 40 g | 11 ms | ±X, ±Y, ±Z | 3 per direction |
| Transit Drop (Proc IV) | — | Per table | — | All faces + corners | Per method |
| Ruck-drop (1.5 m) | Derived | ~100–150 g | ~2 ms | ±Z | 5 drops |

**Notes:**
- Ruck-drop test simulates operator setting down loaded pack from shoulder height; profile to be verified via drop table or free-drop fixture
- Case tested on wheeled transport drop from ~0.3 m curb step

**Pass Criteria:**
- No cell breach, venting, or fire post-shock
- SSR and BMS functional within 5 seconds of shock event
- No cracked welds or broken bus bar connections
- Full functional check passes post-test

---

## 5. Test Sequence

Testing shall be performed in the following sequence to avoid compounding damage and to align with lifecycle exposure order:

1. Baseline functional check (all articles)
2. Altitude (500.6)
3. High Temperature (501.7)
4. Low Temperature (502.7)
5. Temperature Shock (503.7)
6. Humidity (507.6)
7. Salt Fog (509.7)
8. Sand and Dust (510.7)
9. Rain (506.6) — Case only
10. Vibration (514.8)
11. Shock (516.8)
12. Final functional check + disassembly inspection

---

## 6. Required Equipment

- Environmental chamber (capable of −60°C to +88°C, > 95% RH)
- Altitude/low-pressure chamber (to 40,000 ft equivalent)
- Salt fog cabinet (per ASTM B117)
- Sand/dust chamber
- Electrodynamic shaker (> 3 kN, 3-axis or fixture rotation)
- Drop tower or free-fall fixture (2 m min height)
- Electronic load (> 120A @ 50.4V — ~6 kW min)
- CAN-FD data logger (monitoring during vibe/shock)
- Megger insulation tester (500 VDC, > 10 MΩ range)
- Calibrated thermocouple array (type K, ≥ 8 channels)

---

## 7. Safety Precautions

- All Li-Ion testing to be conducted per NAVSEA S9310 precautions (see TP-05)
- Fire suppression (CO₂ or dry chemical) and thermal runaway containment enclosure required for all powered thermal tests
- Safety observer required during all powered altitude and thermal tests
- BMS fault log to be reviewed before initiating each test method
- Emergency stop procedure posted at test station
- Units at > 80% SoC shall not be temperature-shocked without BMS monitoring active

---

## 8. Data Requirements

For each test method, the following shall be recorded:

- Pre-test and post-test functional check results
- Temperature/humidity/pressure profile vs. time (logged at ≥ 1 Hz)
- BMS state (SoC, SoH, cell voltages, temperatures) logged throughout
- CAN-FD error counts during vibration/shock
- Photographs pre-test, post-test, and of any anomalies
- Disassembly inspection records (sacrificial units)

---

## 9. Pass/Fail Summary

A test article passes TP-01 if:
1. It passes all individual method pass criteria listed in Section 4
2. The post-sequence functional check (Section 5, step 12) is fully nominal
3. No safety events (venting, fire, thermal runaway) occur during any test
4. No structural failures that would compromise field deployment or operator safety

---

## 10. References

- MIL-STD-810H, *Environmental Engineering Considerations and Laboratory Tests* (2019)
- ARES Case V2 System Requirements (TBD document number)
- ARES Battery Pack CONOP
- TP-05 — NAVSEA S9310 Li-Ion Safety Test Plan
- Contract FA94512590001
