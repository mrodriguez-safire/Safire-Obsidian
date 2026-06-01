# TP-05 — NAVSEA S9310 Li-Ion Safety Test Plan
**Program:** ARES Battery Pack & Case | Contract FA94512590001
**Revision:** 0.1 DRAFT
**Date:** 2026-04-20
**Prepared by:** Safire Engineering Team
**Customer:** 3rd ASOS / USAF

---

## 1. Purpose

This test plan defines Li-Ion battery safety testing for the ARES Battery Pack in accordance with **NAVSEA S9310-AQ-SAF-010**, *Technical Manual for Lithium-Ion Battery Safety Requirements for US Navy Applications*. Although the primary customer is USAF (3rd ASOS), NAVSEA S9310 is referenced in contract FA94512590001 as an applicable safety standard and is increasingly required across DoD Li-Ion programs. It provides the most rigorous DoD-specific abuse testing framework for high-energy Li-Ion systems.

---

## 2. Background

NAVSEA S9310 was developed in response to Li-Ion thermal runaway incidents aboard naval vessels and aircraft. Its requirements are specifically calibrated for high-energy military battery packs in enclosed and mission-critical environments — the same conditions the ARES Pack will experience aboard CH-47/MH-60 during transport and in field operations. It augments UN 38.3 with military-specific abuse scenarios and tighter pass criteria.

Key ARES risk areas addressed by S9310:
- Thermal runaway containment in enclosed field cases and aircraft cargo
- BMS failure mode safety (single-fault tolerance)
- Charging safety under non-ideal field conditions
- Venting chemistry and gas toxicity
- Hot surface ignition from venting gases

---

## 3. Scope

### 3.1 Test Articles
| Article | Qty | Notes |
|---|---|---|
| ARES Battery Pack (complete) | 5 | Production-representative; 3 for abuse, 2 for characterization |
| Individual cells | 20 | Same chemistry/lot as production pack |
| BMS board + harness (isolated) | 2 | For BMS fault injection testing |

### 3.2 Applicable Sections
| S9310 Section | Title | Applied to ARES |
|---|---|---|
| Section 4 | Battery Safety Requirements | All |
| Section 5 | Battery Management System Requirements | BMS verification |
| Section 6 | Charging Safety | Charging path |
| Section 7 | Abuse Testing | Pack-level |
| Section 8 | Thermal Runaway Containment | Pack + Case |
| Section 9 | Installation and Operating Requirements | Field use advisory |

---

## 4. Battery Management System (BMS) Requirements — Section 5

The BMS is the primary safety layer in the ARES Pack. S9310 requires the BMS to be verified against the following minimum functions:

| Function | S9310 Requirement | ARES BMS Verification |
|---|---|---|
| Cell overvoltage protection | Trip at ≤ 105% of maximum cell voltage | Bench test: apply charge voltage above Vmax; confirm cutoff |
| Cell undervoltage protection | Trip at ≥ minimum cell voltage | Bench test: discharge to UV threshold; confirm cutoff |
| Overcurrent protection (discharge) | Trip at ≤ 150% rated continuous current | Load bank: apply 150% rated load; confirm SSR open |
| Overcurrent protection (charge) | Trip at ≤ 110% rated charge current | Bench: apply 110% charge current; confirm cutoff |
| Overtemperature protection (cell) | Trip at ≤ maximum cell temperature (discharge) | Thermocouple heater on cell; confirm cutoff |
| Overtemperature protection (ambient) | Trip at ≤ pack rated storage temperature | Chamber test; confirm cutoff before storage limit exceeded |
| Short circuit protection | Response within 1 ms | External short via shunt; scope BMS response time |
| Cell imbalance detection | Alert when cell ΔV > 100 mV | Artificially imbalance one cell string; confirm alert via CAN |
| SoC accuracy | ≤ ±5% error at 20°C | Coulomb counting + OCV cross-check across 3 full cycles |
| Communication fault detection | Detect and alarm on CAN bus loss | Disconnect CAN; confirm BMS enters safe state |

**Single-fault tolerance requirement (S9310 Section 5.4):** The BMS shall maintain safe operation with any single component failure. Demonstrate by open-circuiting: (a) one cell voltage sense wire, (b) one temperature sensor, (c) the CAN bus. Verify pack enters safe-state without runaway in each case.

---

## 5. Charging Safety — Section 6

| Scenario | Test Procedure | Pass Criterion |
|---|---|---|
| Overcharge via AC shore power | Apply shore power with charger voltage set 10% above pack Vmax | BMS terminates charge before cell voltage exceeds Vmax |
| Charger output fault (no CC/CV) | Substitute bench PSU for charger; ramp voltage with no current limit | BMS OVP triggers; no cell overcharge |
| Reverse polarity charge input | Apply charge with reversed polarity at input terminals | No fire; BMS/protection diode blocks current |
| Charge at high temperature | Initiate charge with pack at +60°C (ambient) | BMS permits reduced rate or refuses charge; does not permit full charge at high temp |
| Charge at low temperature | Initiate charge with pack at −20°C | BMS either refuses charge or enables internal heater before permitting charge; no lithium plating condition |
| Ground fault during charge | Apply 1 kΩ ground fault between positive rail and chassis | GFCI (if present) or BMS ground fault detection triggers; charge halts |

---

## 6. Abuse Testing — Section 7

These tests are performed on complete ARES Pack assemblies. All tests shall be conducted in a fire-rated test enclosure with continuous video recording, thermocouple logging, and gas monitoring.

### 6.1 Overcharge Abuse
**Scenario:** Charger regulation failure; pack charged well beyond rated cutoff voltage.

| Parameter | Value |
|---|---|
| Charge voltage | 120% of rated pack voltage (50.4V × 1.2 = 60.5V) |
| Charge current | Maximum rated charge current |
| Duration | Until BMS interrupts OR thermal event occurs |
| SoC at start | 50% |
| Monitoring | Cell temperatures (all strings), pack surface temp, OCV |

**Pass Criteria:** No fire or explosion. If BMS interrupts, pass. If BMS fails, pack must vent without external fire. Post-event pack must not reignite within 24 hours.

### 6.2 External Short Circuit (High Energy)
**Scenario:** Both output terminals shorted through zero-resistance conductor (worst case field short — dropped tool bridging output connector).

| Parameter | Value |
|---|---|
| Short resistance | < 5 mΩ (bus bar or copper strap) |
| Duration | Until BMS interrupts; if BMS fails, until natural termination |
| SoC at start | 100% |
| Temperature monitoring | All cell groups, enclosure exterior |

**Pass Criteria:** No fire or explosion. Peak enclosure temperature ≤ 200°C exterior surface. Post-event no reignition within 24 hours.

### 6.3 Crush Test
**Scenario:** Pack caught under vehicle wheel or crushed in cargo net.

| Parameter | Value |
|---|---|
| Crush force | 13 kN applied to widest face (simulates 1,300 kg point load) |
| Crush rate | ≤ 5 mm/s |
| SoC | 100% |

**Pass Criteria:** No explosion. Fire and venting are acceptable but must be contained to enclosure. No molten projectile ejection.

### 6.4 Drop and Impact
**Scenario:** Pack dropped from aircraft loading height (1.8 m) onto concrete.

| Parameter | Value |
|---|---|
| Drop height | 1.8 m (6 ft) |
| Drop surface | Concrete |
| Drop orientation | Flat face, edge, and corner (3 drops each) |
| SoC | 100% |

**Pass Criteria:** No fire or explosion within 1 hour post-drop. No sustained thermal event. BMS may report faults — acceptable.

### 6.5 Nail Penetration (Cell-level)
**Scenario:** Simulate internal short circuit via nail penetration. Cell-level only per S9310.

| Parameter | Value |
|---|---|
| Nail diameter | 3 mm steel |
| Penetration rate | ≤ 80 mm/s |
| Penetration depth | Complete cell diameter |
| SoC | 100% |

**Pass Criteria:** No explosion (fire and venting acceptable). This is the most severe single-cell internal short circuit scenario.

### 6.6 Thermal Runaway Propagation
**Scenario:** Induce controlled thermal runaway in one cell; observe propagation to adjacent cells.

| Parameter | Value |
|---|---|
| Initiation method | Resistive wire heater on target cell, powered to ~200°C surface temp |
| Monitoring | All cell group thermocouples; video IR imaging |
| Duration | Monitor for 2 hours post-event |
| Enclosure | Closed pack (as-shipped configuration) |

**Pass Criteria:**
- No propagation beyond target cell group (preferred)
- If propagation occurs: full containment within pack enclosure; no external fire; no projectile ejection
- Document propagation time and temperatures for design review

---

## 7. Thermal Runaway Containment — Section 8

S9310 Section 8 requires that the pack enclosure and any case/rack that houses the pack demonstrate adequate containment:

| Containment Requirement | Verification |
|---|---|
| Enclosure does not rupture | Post-runaway visual inspection; no fragmentation |
| Venting gases do not impinge on adjacent equipment | Video and IR review of vent direction during runaway test |
| Vent gases do not ignite in the containment zone | Gas composition analysis + ignition temperature comparison |
| Pack can be safely transported after non-propagating event | Demonstrate pack is sealed and stable 1 hour after single-cell event |
| Case enclosure (ARES Case V2) containing a running-away pack | Dedicated combined test: induce runaway in one Pack slot; monitor Case enclosure temp and integrity |

---

## 8. Gas Characterization

During any thermal runaway event (Sections 6.3–6.6), the following gases shall be measured in the enclosure atmosphere:

| Gas | Measurement Method | Threshold of Concern |
|---|---|---|
| Hydrogen fluoride (HF) | Ion-selective electrode or FTIR | > 1 ppm (OSHA TWA) |
| Carbon monoxide (CO) | Electrochemical sensor | > 25 ppm (OSHA TWA) |
| Carbon dioxide (CO₂) | NDIR sensor | > 5,000 ppm |
| Hydrogen (H₂) | Catalytic bead sensor | > 1% LEL |
| Organic vapors (VOC) | PID detector | Record all events |

Results inform operator safety advisories and storage/transport requirements for field use.

---

## 9. Safety Setup Requirements

All S9310 abuse tests shall be conducted under the following conditions:

- Dedicated Li-Ion test cell or fire-rated enclosure (steel, > 3 mm wall, > 0.5 m³ internal volume)
- CO₂ or dry chemical suppression, remotely actuatable, staged outside test cell
- Continuous thermocouple logging (≥ 1 Hz) on all cell groups + external enclosure surfaces
- IR camera (minimum 30 fps, > 320×240 resolution) for propagation tests
- Multi-gas monitor in test cell (continuous logging)
- Personnel at minimum 3 m clearance behind blast shield during all powered abuse tests
- STOP procedure: If surface temperature exceeds 150°C on any external surface during an unfired test, halt and assess before continuing

---

## 10. Pass/Fail Summary

ARES Pack passes TP-05 if:
1. BMS demonstrates all required protection functions including single-fault tolerance
2. All charging safety scenarios are handled by BMS without fire or explosion
3. All abuse tests (6.1–6.6) produce no explosion events
4. Thermal runaway (if induced) is contained within the pack enclosure
5. Gas characterization data is documented and operator safety advisories are issued if thresholds are exceeded
6. Case enclosure containment test demonstrates that a pack runaway does not breach the Case V2 enclosure

---

## 11. References

- NAVSEA S9310-AQ-SAF-010, *Technical Manual for Lithium-Ion Battery Safety Requirements* (current revision)
- MIL-STD-882E (TP-04)
- UN 38.3 (TP-03)
- ARES Battery Pack cell datasheet (TBD — pending cell selection)
- Contract FA94512590001
