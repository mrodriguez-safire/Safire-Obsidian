# TP-04 — MIL-STD-882E System Safety Test Plan
**Program:** ARES Battery Pack & Case | Contract FA94512590001
**Revision:** 0.1 DRAFT
**Date:** 2026-04-20
**Prepared by:** Safire Engineering Team
**Customer:** 3rd ASOS / USAF

---

## 1. Purpose

This test plan defines the system safety verification activities for the ARES Battery Pack (Pack) and ARES Case V2 (Case) in accordance with MIL-STD-882E, *System Safety*. The objective is to demonstrate that identified hazards have been eliminated or controlled to an acceptable risk level, and that safety-critical functions perform as required under normal and failure conditions.

MIL-STD-882E is not a single "test" but a structured hazard analysis and verification program. This document maps each hazard identified in the Preliminary Hazard Analysis (PHA) and Failure Modes and Effects Analysis (FMEA) to a specific verification method (inspection, analysis, demonstration, or test) and records the acceptance criteria.

---

## 2. MIL-STD-882E Risk Acceptance Framework

### 2.1 Severity Categories
| Category | Definition | Examples for ARES |
|---|---|---|
| I — Catastrophic | Death, permanent total disability, system loss | Uncontrolled thermal runaway, explosion, electrocution of operator |
| II — Critical | Permanent partial disability, major system damage | Severe burns, partial pack fire, inverter fault causing equipment damage |
| III — Marginal | Minor injury, minor system damage | Minor shock (< 50V touch), connector damage, pack shutdown mid-mission |
| IV — Negligible | Less than minor injury, minimal damage | Temporary loss of display, nuisance BMS fault |

### 2.2 Probability Levels
| Level | Description | Frequency |
|---|---|---|
| A — Frequent | Likely to occur repeatedly | > 1 in 100 operations |
| B — Probable | Will occur several times | 1 in 100 to 1 in 1,000 |
| C — Occasional | Likely to occur at some time | 1 in 1,000 to 1 in 10,000 |
| D — Remote | Unlikely but possible | 1 in 10,000 to 1 in 1,000,000 |
| E — Improbable | Very unlikely | < 1 in 1,000,000 |

### 2.3 Acceptance Criteria
Per MIL-STD-882E Table II:
- **Catastrophic (I) + Frequent/Probable (A/B):** Unacceptable — system shall not operate
- **Catastrophic (I) + Occasional (C):** Unacceptable — eliminate or redesign
- **Catastrophic (I) + Remote/Improbable (D/E):** Acceptable with review and mitigation documented
- **Critical (II) + any:** Shall be mitigated to the maximum extent practicable; requires program manager or designated authority acceptance
- **Marginal/Negligible (III/IV):** Acceptable with standard design controls

---

## 3. Hazard Register and Verification Matrix

The following hazards are identified for ARES. Each is mapped to a verification activity. Full Preliminary Hazard Analysis (PHA) detail is maintained in the ARES Safety Assessment document.

### 3.1 ARES Battery Pack Hazards

| Hazard ID | Hazard Description | Initial Risk | Mitigation | Residual Risk | Verification Method | TP Reference |
|---|---|---|---|---|---|---|
| HZ-P-01 | Thermal runaway — single cell | II-C | BMS cell-level monitoring, cell-level fuse/protection, enclosure venting path, NAVSEA testing | II-D | Test (abuse testing per TP-05) | TP-05 |
| HZ-P-02 | Thermal runaway — propagation | I-D | Thermal barrier between cells, venting design, enclosure rated for event containment | I-E | Test + Analysis | TP-05, FEA |
| HZ-P-03 | Overcharge | II-C | BMS voltage monitoring, hardware OVP, dual redundant protection | II-E | Test (TP-07 overcharge fault) | TP-07 |
| HZ-P-04 | Overdischarge | III-B | BMS undervoltage cutoff, cell-level UV protection | III-D | Test (TP-06 functional) | TP-06 |
| HZ-P-05 | External short circuit | II-C | BMS overcurrent protection (SSR open), fusing, SSR rated for fault current | II-D | Test (TP-03 T.5, TP-07 fault) | TP-03, TP-07 |
| HZ-P-06 | Operator electric shock (50.4V DC) | II-C | Recessed connectors, insulated housings, no exposed conductors > SELV, EMCON safe | II-D | Inspection + Demonstration | Section 5 |
| HZ-P-07 | Mechanical crush / drop causing internal short | II-D | Enclosure structural design (TP-01 shock), internal cell mounting rigidity | II-E | Test (TP-01 shock, TP-03 T.6) | TP-01, TP-03 |
| HZ-P-08 | Hydrogen fluoride gas release during venting | I-D | Venting path designed away from operator face; NAVSEA-compliant containment recommended in enclosed spaces | I-E | Analysis + Inspection | Section 5 |
| HZ-P-09 | Hot swap causing arc / output transient | III-B | SSR switching, no mechanical contactors; transient < 100ms per spec | III-C | Test (TP-06 hot swap) | TP-06 |
| HZ-P-10 | EMCON failure (RF transmission in radio silence) | II-C (mission-critical) | Hardware BLE disable switch; verified by RE102 sweep | II-D | Test (TP-02 EMCON) | TP-02 |

### 3.2 ARES Case V2 Hazards

| Hazard ID | Hazard Description | Initial Risk | Mitigation | Residual Risk | Verification Method | TP Reference |
|---|---|---|---|---|---|---|
| HZ-C-01 | 120VAC shock from inverter output | I-C | GFCI on AC output, recessed NEMA 5-20, inverter fault detection | I-D | Test (GFCI trip verification) | TP-06 |
| HZ-C-02 | Inverter runaway / uncontrolled AC output | II-C | Inverter OVP, thermal shutdown, BMS upstream cutoff | II-D | Test (TP-07 fault injection) | TP-07 |
| HZ-C-03 | Battery thermal runaway in Case enclosure | I-D | Case venting, fire-rated pack slot insulation, smoke detection if integrated | I-E | Test + Analysis | TP-05 |
| HZ-C-04 | Backfeed from AC input to grid | II-C | Transfer switch / relay isolation verified | II-D | Test (TP-06 AC isolation) | TP-06 |
| HZ-C-05 | Case tipping / instability under load | III-B | Wheels and handle design, CG analysis | III-D | Inspection + Demonstration | Section 5 |
| HZ-C-06 | Charging fault — overcharge from AC shore | II-C | Charger management IC with OVP; BMS secondary protection | II-D | Test (TP-07 charger fault) | TP-07 |
| HZ-C-07 | Arctic cold start — heater ignition / overtemp | II-D | Heater PTC-limited; BMS temp monitoring; thermal cutout on heater | II-E | Test (TP-01 cold temperature) | TP-01 |
| HZ-C-08 | EMI from inverter disrupting TACP comms | II-B (mission) | EMI filtering on inverter output; RE102 verification | II-D | Test (TP-02 RE102) | TP-02 |

---

## 4. Safety-Critical Functions (SCFs)

The following functions are designated Safety-Critical per MIL-STD-882E definition (failure could result in Category I or II hazard). These functions require independent verification beyond standard functional testing.

| SCF ID | Function | System | Hazard Mitigated |
|---|---|---|---|
| SCF-01 | BMS overcurrent protection — SSR open on fault | Pack | HZ-P-05 |
| SCF-02 | BMS overvoltage protection — charge cutoff | Pack | HZ-P-03 |
| SCF-03 | BMS overtemperature protection — discharge cutoff | Pack | HZ-P-01 |
| SCF-04 | BMS undervoltage protection — discharge cutoff | Pack | HZ-P-04 |
| SCF-05 | EMCON hardware RF disable | Pack | HZ-P-10 |
| SCF-06 | AC output GFCI protection | Case | HZ-C-01 |
| SCF-07 | Inverter shutdown on over-voltage / over-temperature | Case | HZ-C-02 |
| SCF-08 | AC input isolation relay / transfer switch | Case | HZ-C-04 |
| SCF-09 | Case heater thermal cutout (independent of BMS) | Case | HZ-C-07 |

---

## 5. Verification Activities

### 5.1 Inspection Checklist
The following shall be verified by physical inspection prior to any functional testing:

| Item | Acceptance Criterion |
|---|---|
| No exposed conductors > SELV (42.4V peak) accessible to operator | All conductive surfaces > SELV within recessed, insulated, or guarded enclosures |
| Venting path on Pack | Venting path directed away from operator face and grip locations; flow area ≥ TBD mm² |
| Case AC port recessed | NEMA 5-20 outlet recessed ≥ 6 mm from outer surface or guarded |
| Heater circuit isolation | Heater power not accessible from exterior; PTC thermal limit verified on spec sheet |
| Connector keying | High-current pack-to-case connector is keyed to prevent reverse insertion |
| Labeling | Voltage, current, polarity, and caution labels present on all high-voltage surfaces |
| Case wheel/caster load rating | Rated for system mass (case + 2 packs + inverter) ≥ 2× |

### 5.2 Safety-Critical Function Tests
Each SCF shall be individually verified per the following:

| SCF | Test Procedure | Pass Criterion |
|---|---|---|
| SCF-01 (Overcurrent) | Apply 150% rated current via load bank; monitor SSR state | SSR opens within 100 ms; output de-energized |
| SCF-02 (OVP) | Force charge voltage above cell Vmax via bench PSU; bypass standard charger | BMS halts charge within 1 second; fault logged |
| SCF-03 (OTP) | Heat cell thermocouple above BMS high-temp threshold (external heat gun on cell face) | BMS halts discharge within 5 seconds; fault logged |
| SCF-04 (UVP) | Discharge pack to UV cutoff threshold; monitor output | BMS halts discharge; output de-energized; fault logged |
| SCF-05 (EMCON) | Assert EMCON switch; perform RE102 sweep (reference TP-02) | No detectable RF emission from BLE port |
| SCF-06 (GFCI) | Apply 5 mA ground fault on AC output per UL 943 procedure | GFCI trips within 25 ms |
| SCF-07 (Inverter OVP/OTP) | Force inverter output above rated voltage via load manipulation; heat inverter above thermal limit | Inverter shuts down; upstream BMS notified via CAN |
| SCF-08 (AC Isolation) | Energize AC input; verify no backfeed on DC bus; confirm relay state | DC bus unaffected; relay open confirmed |
| SCF-09 (Heater cutout) | Apply external heat to heater assembly above cutout temperature | Heater power interrupts; independent of BMS command |

### 5.3 Analysis Tasks

The following hazards are partially mitigated by design analysis rather than test alone:

- **HZ-P-02 (Thermal runaway propagation):** Finite element thermal analysis of cell-to-cell heat propagation required. Analysis must demonstrate that a single-cell runaway does not propagate to adjacent cells under worst-case initial SoC. Enthalpy input from cell datasheet ARC testing (if available) or literature values for cell chemistry.
- **HZ-P-08 (HF gas release):** Analysis of venting chemistry for the selected cell chemistry at end-of-life. Gas dispersal direction must be quantified. Safety advisory to operators required if HF generation is confirmed.
- **HZ-C-03 (Thermal runaway in Case):** Confirm Case enclosure volume and venting area are adequate to prevent overpressure rupture given worst-case concurrent runaway of both packs (conservative bounding case).

---

## 6. Operator Safety Demonstration

A live operator safety demonstration shall be performed with a representative Pack and Case system:

1. **Hot swap with operator hands on pack:** Demonstrate that hot swap transition does not produce perceptible shock or arc visible to operator
2. **Drop from shoulder height (1.5 m) onto concrete:** Demonstrate no immediate safety event (fire, venting, burst) within 5 minutes post-drop
3. **EMCON activation under RF monitoring:** Demonstrate audible/visual confirmation of EMCON mode and simultaneous RE102 spot check
4. **Wet environment (rain simulation):** Operate Case for 5 minutes under rain simulation (garden hose); confirm no GFCI trip without actual ground fault

---

## 7. Risk Acceptance and Sign-Off

All Category I (Catastrophic) risks at residual level D or E require:
- Program Manager (Darren) written acceptance
- Customer POC (Captain Shaw) notification and acknowledgment
- Documentation in ARES Safety Assessment Report

All Category II (Critical) risks require:
- Engineering lead (Danny Kim) written acceptance in safety log
- Safire QA sign-off prior to delivery

---

## 8. Pass/Fail Summary

ARES Pack and Case pass TP-04 if:
1. All hazards in the Hazard Register have been mitigated to residual risk levels per Section 3
2. All Safety-Critical Functions (SCF-01 through SCF-09) pass their individual verification tests
3. All inspection checklist items are satisfied
4. All open analysis tasks are completed and reviewed by engineering lead
5. No Category I or II hazard remains at Occasional (C) or higher probability without written acceptance

---

## 9. References

- MIL-STD-882E, *System Safety* (2012)
- ARES Preliminary Hazard Analysis (PHA) — to be developed
- ARES FMEA — to be developed (TP-07 inputs)
- TP-01 through TP-07 (all ARES test plans)
- Contract FA94512590001
- NAVSEA S9310-AQ-SAF-010 (TP-05)
