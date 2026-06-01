# TP-02 — MIL-STD-461 EMI/EMC Test Plan
**Program:** ARES Battery Pack & Case | Contract FA94512590001
**Revision:** 0.2 DRAFT
**Date:** 2026-04-20
**Prepared by:** Safire Engineering Team
**Customer:** 3rd ASOS / USAF

---

## 1. Purpose

This test plan defines the electromagnetic interference (EMI) and electromagnetic compatibility (EMC) testing procedures for the ARES Battery Pack (Pack) and ARES Case V2 (Case) in accordance with MIL-STD-461G, *Requirements for the Control of Electromagnetic Interference Characteristics of Subsystems and Equipment*. The objective is to verify that ARES equipment does not interfere with co-located radio and electronic systems (particularly TACP comms: PRC-117G, PRC-152A) and is not susceptible to the electromagnetic environment of its intended platforms.

---

## 2. Background and EMI Risk Factors

The ARES system presents several EMI risk vectors that drive this test plan:

- **Solid-State Relays (SSRs):** High-dV/dt switching transients at 50.4V/120A can generate broadband conducted and radiated emissions
- **CAN-FD bus at up to 8 Mbps:** A differential bus with fast edges that can radiate if cable shielding or termination is compromised
- **BLE radio (depot comms):** Transmits at 2.4 GHz; must not interfere with comms systems; EMCON mode must fully suppress
- **Inverter (Case V2):** PWM switching stage generating harmonics from ~20 kHz to >1 MHz; major conducted and radiated emissions source
- **USB-C PD 3.1 (240W):** High-current charging protocol with fast PD negotiation pulses
- **Co-location risk:** TACP operators carry PRC-117G and PRC-152A within 1–3 meters of the Pack; any emissions in 30–512 MHz degrade HF/VHF comms

---

## 3. Scope

### 3.1 Test Articles
| Article | Configuration | Qty |
|---|---|---|
| ARES Battery Pack | 14s6p, SSR, BMS, CAN-FD, BLE, USB-C PD | 2 |
| ARES Case V2 | Dual-slot, inverter, charging, Nett Warrior port | 2 |
| Combined System | Case + 2 Packs, fully loaded | 1 |

### 3.2 Applicable Limits
Platform: **Army/USAF Ground** (primary), **Rotary Wing** (secondary — CH-47, MH-60 during transport).

Per MIL-STD-461G, the applicable limit set is **Army Ground** unless contract specifies otherwise. Navy limits (which are more stringent) shall be applied for comparison given NAVSEA involvement; any exceedances against Navy limits shall be flagged for review.

---

## 4. General Measurement Requirements

The following requirements apply across all test methods in this plan and shall be documented in each test report.

### 4.1 Instrumentation Calibration
- All measurement instruments (EMI receivers, spectrum analyzers, antennas, LISNs, current probes) shall have valid NIST-traceable calibration certificates with calibration date within 12 months of test
- Antenna factors (AF) and cable correction factors shall be applied to all radiated measurements
- LISN insertion loss correction shall be applied to all conducted measurements

### 4.2 EMI Receiver Settings
Unless a specific method overrides these, the following defaults apply per MIL-STD-461G Section 5.4:

| Parameter | Emissions (CE/RE) | Susceptibility (CS/RS) |
|---|---|---|
| Detector | Peak (initial scan); Quasi-Peak or Average on limit exceedances | N/A |
| Dwell time at each frequency | ≥ 1 second (narrowband); ≥ 0.015 s/Hz for broadband | Per injection level |
| Pre-amplifier | Use if EUT signal < 6 dB above receiver noise floor | — |

### 4.3 EUT Operating Modes During Measurement
For each test method, measurements shall be taken in the following EUT modes unless otherwise stated:
1. **Pack discharge mode** — 50% rated load (60A)
2. **Pack discharge mode** — 100% rated load (120A)
3. **Pack charge mode** — standard CC/CV charge
4. **Pack idle / standby** — BMS active, no load
5. **BLE active** — advertising mode (EMCON OFF)
6. **CAN-FD active** — full-rate broadcast
7. **EMCON mode** — all RF suppressed

For Case:
1. **Inverter active** — 50% rated AC load
2. **Inverter active** — 100% rated AC load
3. **DC charging** — 24V vehicle input
4. **AC charging** — 120VAC shore power

The worst-case mode shall be identified and documented; the pass/fail determination is made against the worst-case measurement.

### 4.4 Background / Ambient Scan
Before placing the EUT on the test bench, a background ambient scan shall be performed for each method with EUT powered off. Any ambient signals within 6 dB of the applicable limit shall be documented. The EUT measurement shall not be penalized for pre-existing ambient signals that exceed its own contribution by 6 dB or more.

---

## 5. Test Methods

### 5.1 CE101 — Conducted Emissions, Power Leads, 30 Hz – 10 kHz

**Objective:** Verify that audio-frequency emissions on DC power leads (pack output, charging input) do not degrade power quality on shared vehicle or generator busses.

#### Measurement Method

**Transducer:** 5 μH LISN per MIL-STD-461G Figure CE101-1. The LISN shall be placed in the power lead between the EUT and the simulated power source. For the Pack output leads, a 5 μH LISN shall be placed on both the positive and negative conductors separately.

**Connection procedure:**
1. Insert LISN in series with each power lead under test (positive conductor first, then negative)
2. Terminate the LISN measurement port with 50Ω when not measuring
3. Connect LISN measurement port to EMI receiver via calibrated coaxial cable
4. Verify LISN impedance characteristic: 5 μH ± 20% confirmed by insertion loss check prior to test

**Receiver settings:**
| Parameter | Value |
|---|---|
| Frequency range | 30 Hz – 10 kHz |
| Resolution bandwidth (RBW) | 10 Hz |
| Detector | Peak (scan); Quasi-Peak (on exceedances) |
| Sweep type | Stepped; minimum dwell 1 second per frequency step |
| Input attenuation | Set so max signal is ≤ −10 dBm at receiver input |

**Measurement procedure:**
1. Perform ambient background scan with EUT off; record
2. Power EUT; allow 5-minute warm-up at rated load
3. Set load to 50% rated (60A for Pack); begin sweep 30 Hz – 10 kHz
4. Identify all peaks within 6 dB of limit; re-measure with Quasi-Peak detector
5. Repeat at 100% rated load (120A)
6. For Case: measure DC input leads during 24V vehicle charge at rated current
7. Apply LISN insertion loss correction to all data
8. Plot measured data against MIL-STD-461G CE101 Army Ground limit

**Data recorded:** Frequency, amplitude (dBμV), detector type, EUT operating mode, LISN position (positive/negative lead).

**Pass Criteria:** All emissions below MIL-STD-461G CE101 limit, Army Ground, with Quasi-Peak detector.

---

### 5.2 CE102 — Conducted Emissions, Power Leads, 10 kHz – 10 MHz

**Objective:** Verify RF-frequency conducted emissions on DC power leads and AC output (Case inverter output, 120VAC port).

#### Measurement Method

**Transducer:** 50 μH / 50Ω LISN per MIL-STD-461G Figure CE102-1. LISN rated for ≥ 200A continuous for Pack discharge leads.

**Connection procedure:**
1. Insert 50 μH LISN on each power conductor (positive and negative separately for DC; Line and Neutral for AC)
2. Bond LISN chassis to test bench ground plane
3. Connect LISN measurement port to EMI receiver via low-loss coaxial cable (< 0.5 dB/m at 10 MHz)
4. Terminate unused LISN measurement port with 50Ω
5. Verify LISN: apply known 1 MHz signal at LISN input; confirm receiver reading within ±1 dB of expected after insertion loss correction

**Receiver settings:**
| Parameter | Value |
|---|---|
| Frequency range | 10 kHz – 10 MHz |
| RBW | 1 kHz (10 kHz – 1 MHz); 10 kHz (1 MHz – 10 MHz) |
| Detector | Peak (scan); Quasi-Peak (on narrowband exceedances); Average (on broadband exceedances) |
| Sweep time | Minimum 1 s/kHz in stepped mode |
| Video bandwidth (VBW) | 3× RBW minimum |

**Measurement procedure:**
1. Ambient scan with EUT off; record and compare to limit
2. EUT at 50% load; sweep 10 kHz – 10 MHz on Pack positive output lead
3. EUT at 100% load; repeat sweep
4. Flag all peaks within 6 dB of limit; hold at each peak with Quasi-Peak detector for ≥ 1 second
5. For broadband noise floors within 6 dB of limit: switch to Average detector; dwell ≥ 1 second
6. For Case: repeat on AC output (Line + Neutral) at 50% inverter load; note inverter switching frequency and all harmonics
7. For Case: repeat on DC input leads (24V vehicle) during charge cycle
8. Apply LISN insertion loss and cable correction factors

**Notes specific to ARES:**
- Inverter fundamental switching frequency (TBD, expected 20–100 kHz) and its harmonics will appear as narrowband peaks; identify each harmonic and compare to limit individually
- USB-C PD negotiation pulses create burst emissions; use max-hold sweep mode to capture worst-case burst

**Data recorded:** Frequency, amplitude (dBμV), detector type, EUT load level, identified harmonic assignments.

**Pass Criteria:** All emissions below MIL-STD-461G CE102 limit, Army Ground.

---

### 5.3 CE106 — Conducted Emissions, Antenna Port, 10 kHz – 40 GHz (BLE only)

**Objective:** Verify that BLE antenna port emissions are confined to the 2.4 GHz ISM band and do not produce out-of-band spurious in restricted communication frequencies.

#### Measurement Method

**Transducer:** Direct connection — 50Ω N-type or SMA adapter at the BLE antenna port. If the BLE antenna is integrated (PCB trace or chip antenna), use a calibrated near-field H-field probe at the antenna element per MIL-STD-461G CE106 guidance for non-accessible antenna ports.

**Connection procedure:**
1. Remove BLE antenna; attach precision 50Ω SMA termination temporarily to verify port impedance
2. Connect spectrum analyzer via low-loss coaxial cable and calibrated attenuator (10–20 dB pad to protect analyzer input)
3. If integrated antenna: position calibrated near-field probe at 1 cm from antenna element; record probe calibration factor
4. Tune spectrum analyzer to 2.4 GHz center; verify BLE signal visible at rated TX power

**Receiver settings:**
| Parameter | Value |
|---|---|
| Frequency range | 10 kHz – 6 GHz (two sweeps: 10 kHz–1 GHz; 1–6 GHz) |
| RBW | 100 kHz (wideband survey); 30 kHz (for detailed spurious check) |
| Detector | Peak; Max-Hold for 60 seconds to capture all BLE advertising packets |
| Reference level | Set 10 dB above expected BLE TX power |

**Measurement procedure:**
1. Enable BLE advertising mode; confirm EMCON is OFF
2. Wideband sweep 10 kHz – 6 GHz with max-hold, 60-second acquisition
3. Identify fundamental at 2.402–2.480 GHz; record peak power per channel
4. Inspect all other frequencies for spurious emissions; flag any > −13 dBm (typical CE106 limit for out-of-band spurious)
5. Assert EMCON hardware switch; repeat full sweep with max-hold 60 seconds
6. Confirm no detectable emissions from BLE port in EMCON mode (pass threshold: < −80 dBm or noise floor of setup, whichever is higher)

**Data recorded:** Frequency, amplitude (dBm), BLE advertising channel map, EMCON state, near-field probe factor (if applicable).

**Pass Criteria:**
- Fundamental emission at 2.402–2.480 GHz; all out-of-band spurious below CE106 limits
- EMCON mode: no detectable BLE emissions across full sweep (< −80 dBm)

---

### 5.4 CS101 — Conducted Susceptibility, Power Leads, 30 Hz – 150 kHz

**Objective:** Verify that low-frequency ripple and transients on the vehicle power bus do not disrupt Pack or Case operation.

#### Measurement Method

**Injection transducer:** Audio-frequency injection transformer (current injection transformer, 30 Hz – 150 kHz, rated for EUT operating current). For high-current Pack leads (> 60A), a split-core injection transformer with sufficient window area is required. Signal generator output amplified by a low-distortion audio power amplifier (≥ 100W, 4Ω output impedance).

**Connection procedure:**
1. Place injection transformer over the EUT power lead between EUT and LISN/source
2. Connect signal generator → power amplifier → injection transformer primary
3. Calibrate injection level: use current probe on the EUT lead to verify injected current amplitude matches CS101 Table level at each frequency step; record calibration transfer impedance
4. Connect monitoring equipment: current probe + oscilloscope on EUT output for dropout detection; CAN-FD analyzer on CAN bus; voltmeter on Pack output terminals

**Signal parameters:**
| Parameter | Value |
|---|---|
| Frequency range | 30 Hz – 150 kHz |
| Waveform | Sinusoidal |
| Level | Per MIL-STD-461G CS101 Figure, Army Ground (voltage across LISN) |
| Frequency step | ≤ 1/3 octave steps |
| Dwell per step | ≥ 1 second (sufficient for EUT response detection) |

**Measurement procedure:**
1. Establish EUT baseline: nominal load, CAN-FD active, BMS logging
2. Set injection level per CS101 limit at starting frequency (30 Hz); verify with current probe
3. Step through frequencies; monitor EUT output voltage for dropout > 5%, CAN-FD for error frames, BMS fault register
4. At each step: record injected level (dBμA), EUT output voltage deviation, CAN error count
5. If EUT shows degradation: hold at that frequency; reduce level until degradation clears; record susceptibility threshold
6. Repeat on both positive and negative power leads independently

**Data recorded:** Frequency, injected level (dBμA), EUT output voltage (V, deviation %), CAN-FD error count, BMS fault codes, EUT operating mode.

**Pass Criteria:** No output dropout > 5%, no BMS faults, no CAN-FD errors throughout injection sweep.

---

### 5.5 CS114 — Conducted Susceptibility, Bulk Current Injection, 10 kHz – 200 MHz

**Objective:** Verify immunity of power and signal cables to RF bulk current injection representing the installed platform RF environment.

#### Measurement Method

**Injection transducer:** Calibrated bulk current injection (BCI) probe, rated 10 kHz – 200 MHz. Calibration fixture (50Ω terminated transmission line per CS114 calibration procedure) used to establish injection probe transfer impedance prior to test.

**Connection procedure:**
1. Route EUT cable harness (power output, CAN-FD, USB-C, charging cable) in representative field layout on non-conductive bench surface
2. Clamp BCI probe over cable bundle under test (one bundle at a time)
3. Connect signal generator → broadband RF amplifier (≥ 25W, 50Ω output) → directional coupler → BCI probe
4. Monitor forward and reflected power via directional coupler; reflected power > 30% of forward indicates impedance mismatch — adjust or note
5. Connect monitoring CAN-FD analyzer and output voltage monitoring as for CS101

**Calibration (per MIL-STD-461G CS114 procedure):**
1. Place BCI probe on calibration fixture (50Ω terminated line substituted for EUT cable)
2. Adjust RF generator/amplifier output so induced current = CS114 limit level (dBμA) at each frequency
3. Record generator/amplifier control settings vs. frequency as the injection calibration table
4. Apply same control settings during EUT test (substitution method)

**Injection parameters:**
| Parameter | Value |
|---|---|
| Frequency range | 10 kHz – 200 MHz |
| Level | Per MIL-STD-461G CS114 limit curve (dBμA into 50Ω fixture) |
| Waveform | CW sinusoidal |
| Frequency step | ≤ 1/3 octave (logarithmic) |
| Dwell per step | ≥ 1 second |
| Cable bundles tested | Pack output, CAN-FD bus cable, USB-C cable, Case DC charging cable, Case AC output cable |

**Measurement procedure:**
1. Apply injection to Pack output power cable bundle; sweep 10 kHz – 200 MHz
2. Monitor: output voltage (deviation %), CAN-FD error frames, BMS fault register, USB-C link state
3. Repeat for each cable bundle separately
4. If degradation observed at any frequency: reduce level until degradation threshold identified; record
5. For Case: repeat all bundles with inverter active at 50% load

**Data recorded:** Frequency, injected level (dBμA), cable bundle ID, EUT output deviation, CAN error count, BMS fault codes.

**Pass Criteria:** No loss of function, no BMS faults, CAN-FD communication maintained (< 0.1% error rate), USB-C link maintained throughout all sweeps.

---

### 5.6 CS115 — Conducted Susceptibility, Bulk Current Injection, Impulse Excitation

**Objective:** Verify immunity to impulse currents representing electrostatic discharge (ESD) events and nearby lightning-induced transients on cables.

#### Measurement Method

**Injection transducer:** Same BCI probe as CS114. Signal source replaced with impulse generator per MIL-STD-461G CS115 specifications.

**Impulse parameters:**
| Parameter | Value |
|---|---|
| Pulse waveform | Trapezoidal per MIL-STD-461G CS115 Figure |
| Rise time | ≤ 2 ns |
| Pulse width | 30 ns ± 30% |
| Repetition rate | 30 pulses per second |
| Duration | 5 minutes per cable position |
| Polarity | Both positive and negative |

**Connection procedure:**
1. Same cable routing and BCI probe placement as CS114
2. Connect impulse generator to BCI probe; verify pulse waveform on 1 GHz oscilloscope at calibration fixture before applying to EUT
3. Monitor EUT as for CS114

**Measurement procedure:**
1. Apply impulse injection to each cable bundle for 5 minutes per MIL-STD-461G CS115
2. Monitor EUT output, CAN-FD, BMS faults throughout
3. Perform full functional check immediately after each cable bundle test
4. Inspect for physical damage (arc marks, damaged connectors) post-test

**Data recorded:** Cable bundle ID, polarity tested, any anomalies observed, post-test functional check result.

**Pass Criteria:** No permanent damage; full functional check passes immediately after each injection.

---

### 5.7 CS116 — Conducted Susceptibility, Damped Sinusoidal Transients, 10 kHz – 100 MHz

**Objective:** Verify immunity to damped sinusoidal transients representing switching transients, relay operations, and bus disturbances on military vehicle power systems.

#### Measurement Method

**Injection transducer:** BCI probe (same as CS114/CS115) for cable injection; coupling/decoupling network (CDN) for direct power lead injection at lower frequencies.

**Transient parameters:**
| Parameter | Value |
|---|---|
| Waveform | Damped sinusoid, Q ≥ 20 |
| Frequencies | 10 kHz, 100 kHz, 1 MHz, 10 MHz, 30 MHz, 100 MHz (minimum) |
| Peak level | Per MIL-STD-461G CS116 Table |
| Repetition rate | ≥ 1 pulse per second |
| Duration | ≥ 30 seconds per frequency |
| Polarity | Both positive and negative |

**Connection procedure:**
1. For 10 kHz – 1 MHz: use CDN injection directly on power leads (in series, as for CE102 LISN location)
2. For 1 MHz – 100 MHz: use BCI probe injection on cable bundles
3. Verify peak transient voltage/current on oscilloscope at calibration fixture before applying to EUT

**Measurement procedure:**
1. Apply damped sinusoidal injection at each frequency step; 30-second minimum dwell
2. Monitor EUT output, CAN-FD, BMS faults throughout
3. If EUT shows degradation: hold at that frequency/level; record susceptibility threshold
4. Functional check after all frequency steps complete

**Data recorded:** Frequency, peak level (V or A), EUT response (degradation or pass), functional check result.

**Pass Criteria:** No loss of function during injection; full functional check passes after test.

---

### 5.8 RE101 — Radiated Emissions, Magnetic Field, 30 Hz – 100 kHz

**Objective:** Measure low-frequency magnetic field emissions from ARES power circuitry (SSR switching currents, DC bus).

#### Measurement Method

**Transducer:** 13.3 cm diameter shielded loop antenna per MIL-STD-461G RE101. Antenna calibration factors (AF in dBΩ/m) from current NIST-traceable calibration certificate shall be applied to convert receiver readings to field strength (dBpT).

**Antenna placement:**
- Position loop antenna face at **7 cm** from the nearest surface of the EUT
- Scan antenna in three orientations (X, Y, Z axes) at each measurement location
- Measurement locations: each face of Pack/Case enclosure (top, bottom, front, back, left, right)
- Record worst-case orientation and location

**Receiver settings:**
| Parameter | Value |
|---|---|
| Frequency range | 30 Hz – 100 kHz |
| RBW | 10 Hz (30–1 kHz); 100 Hz (1–10 kHz); 1 kHz (10–100 kHz) |
| Detector | Peak |
| Sweep mode | Stepped; 1 second minimum dwell per step |

**Measurement procedure:**
1. Perform ambient background scan with EUT off at all measurement locations; record ambient field levels
2. Energize EUT at 100% discharge load (worst case for SSR/bus bar currents)
3. Scan antenna across each EUT face in all three orientations; identify worst-case position and orientation
4. At worst-case position: sweep 30 Hz – 100 kHz with peak detector; record spectrum
5. Apply antenna factor: H-field (dBpT) = Receiver reading (dBμV) + AF (dBΩ/m) − 20 log(0.133) correction term per RE101 procedure
6. Plot corrected field levels against MIL-STD-461G RE101 Army Ground limit
7. Repeat for Case at 50% and 100% inverter load (inverter switching current adds LF magnetic field)

**Data recorded:** EUT face, antenna orientation, frequency, receiver reading (dBμV), corrected H-field (dBpT), EUT operating mode.

**Pass Criteria:** Corrected H-field below MIL-STD-461G RE101 limit, Army Ground, at all measurement positions.

---

### 5.9 RE102 — Radiated Emissions, Electric Field, 10 kHz – 18 GHz

**Objective:** Verify that electric field emissions from ARES equipment do not interfere with TACP communication equipment, particularly in the 30–512 MHz band (PRC-117G, PRC-152A operating range).

#### Measurement Method

**Transducers and frequency band coverage:**
| Frequency Range | Antenna Type | Placement |
|---|---|---|
| 10 kHz – 30 MHz | Rod antenna (41 cm per MIL-STD-461G) or biconical with pre-amp | 1 m from EUT |
| 30 MHz – 200 MHz | Biconical antenna | 1 m from EUT |
| 200 MHz – 1 GHz | Log-periodic (LPDA) antenna | 1 m from EUT |
| 1 GHz – 18 GHz | Double-ridged waveguide horn | 1 m from EUT |

**Antenna placement:**
- All antennas at **1 m** from the nearest EUT surface per MIL-STD-461G RE102
- Antenna height: aligned with the centroid of the EUT (nominally 1 m above ground plane)
- Measure in both **horizontal** and **vertical** polarization at each frequency range; record worst case
- EUT positioned on non-conductive table; all cables dressed per field deployment configuration (50 cm overhang over table edge, bonded to ground plane)

**Receiver settings:**
| Frequency Range | RBW | Detector | Sweep |
|---|---|---|---|
| 10 kHz – 1 MHz | 1 kHz | Peak | Stepped, 1 s/step |
| 1 MHz – 30 MHz | 10 kHz | Peak | Stepped, 1 s/step |
| 30 MHz – 1 GHz | 100 kHz | Peak | Stepped or swept; max-hold 30 s per polarization |
| 1 GHz – 18 GHz | 1 MHz | Peak | Swept; max-hold 30 s per polarization |

**Measurement procedure:**
1. Perform shielded room ambient scan with EUT off; document all ambient signals
2. Energize EUT in worst-case operating mode (all subsystems active: CAN-FD, BLE, USB-C charging, discharge load 100%)
3. Measure with rod/biconical at 10 kHz – 30 MHz; horizontal and vertical polarization; record worst case
4. Replace with biconical; sweep 30 – 200 MHz (horizontal and vertical); max-hold 30 seconds; record all peaks
5. **CRITICAL CHECK at 30 – 512 MHz:** Slow-sweep or stepped-mode scan at 100 kHz RBW; identify any emission within 6 dB of limit in this sub-band; flag for detailed Quasi-Peak measurement
6. Replace with LPDA; sweep 200 MHz – 1 GHz; max-hold 30 seconds
7. Replace with horn; sweep 1 – 18 GHz; max-hold 30 seconds (captures BLE at 2.4 GHz)
8. Apply antenna factors and cable correction: E-field (dBμV/m) = Receiver reading (dBμV) − Cable loss (dB) + AF (dB/m)
9. Plot corrected E-field against MIL-STD-461G RE102 Army Ground limit
10. For all peaks within 6 dB of limit: re-measure with Quasi-Peak detector; dwell ≥ 1 second
11. Repeat measurements in EMCON mode; verify all emissions drop below limit with BLE suppressed
12. For Case: repeat with inverter at 50% and 100% load — inverter harmonics are expected to be dominant above 30 MHz

**Antenna factor application example:**
> E (dBμV/m) = V_rx (dBμV) + AF (dB/m) + L_cable (dB)
> where L_cable is measured insertion loss of coaxial cable from antenna to receiver at each frequency, and AF is taken from the antenna calibration certificate.

**Notes specific to ARES:**
- CAN-FD at 8 Mbps fundamental: ~8 MHz; 5th harmonic at ~40 MHz; 13th harmonic at ~104 MHz — all in PRC-117G band. Monitor closely.
- BLE at 2.4 GHz will appear as a narrowband peak; EMCON mode must suppress below RE102 limit
- Inverter PWM harmonics: if fundamental is 50 kHz, expect harmonics at 50/100/150/200/250 kHz extending into the 30–512 MHz range at high harmonic numbers — this is the most likely RE102 exceedance mechanism

**Data recorded:** Frequency, antenna type, polarization, receiver reading (dBμV), antenna factor (dB/m), cable loss (dB), corrected E-field (dBμV/m), EUT operating mode, emission source identification (where possible).

**Pass Criteria:** Corrected E-field below MIL-STD-461G RE102 limit, Army Ground, across all frequencies, both polarizations, in all EUT operating modes. EMCON mode must bring all emissions below RE102 limit.

---

### 5.10 RS101 — Radiated Susceptibility, Magnetic Field, 30 Hz – 100 kHz

**Objective:** Verify that BMS sensing circuits and firmware are not affected by low-frequency magnetic field exposure representative of vehicle and rotating machinery environments.

#### Measurement Method

**Field generation transducer:** Helmholtz coil or single-turn large loop antenna placed around the EUT per MIL-STD-461G RS101 Figure. Coil shall generate a calibrated H-field level as specified in RS101 Table across the EUT volume.

**Field calibration:**
1. Prior to EUT test, position calibrated reference loop antenna (known AF) at the center of the Helmholtz coil
2. Drive Helmholtz coil with audio amplifier + signal generator; adjust drive level until measured H-field at coil center equals RS101 required level at each frequency step
3. Record signal generator/amplifier control settings as calibration table (dBμA drive vs. frequency)
4. Apply same drive levels during EUT test (substitution method)

**Applied field levels:**
| Frequency Range | H-field Level (Army Ground) |
|---|---|
| 30 Hz – 100 kHz | Per MIL-STD-461G RS101 Table, Army Ground |

**Monitoring setup:**
- CAN-FD analyzer connected to Pack CAN bus; log all error frames
- BMS fault register polled via CAN at ≥ 1 Hz
- Pack output voltage monitored on oscilloscope (trigger on dropout > 5%)
- Cell voltage telemetry logged (confirm no false BMS triggers from induced noise on sense wires)

**Measurement procedure:**
1. Establish EUT baseline (nominal operation, no H-field)
2. Apply H-field at 30 Hz; dwell ≥ 1 second; monitor all channels
3. Step through frequencies to 100 kHz at ≤ 1/3 octave steps
4. If degradation observed: reduce field level until no degradation; record susceptibility threshold
5. Functional check at end of sweep

**Data recorded:** Frequency, applied H-field level (dBpT), EUT response (pass/degradation), CAN error count, BMS fault codes.

**Pass Criteria:** No BMS faults, no false protection trips, no CAN-FD errors, output voltage deviation < 5% throughout entire sweep.

---

### 5.11 RS103 — Radiated Susceptibility, Electric Field, 2 MHz – 40 GHz

**Objective:** Verify system immunity to high-intensity radiated electric fields consistent with ground vehicle and rotary wing platform environments, including co-site transmitters and HIRF environments.

#### Measurement Method

**Field generation equipment:**
| Frequency Range | Antenna | Amplifier |
|---|---|---|
| 2 – 30 MHz | Biconical (or tuned dipole) | Broadband linear amplifier, ≥ 100W |
| 30 – 200 MHz | Biconical | Broadband linear amplifier, ≥ 100W |
| 200 MHz – 1 GHz | Log-periodic (LPDA) | Broadband TWT or solid-state amplifier, ≥ 100W |
| 1 – 18 GHz | Standard gain horn | TWT amplifier, ≥ 20W |
| 18 – 40 GHz | Standard gain horn | Solid-state or TWT amplifier, ≥ 5W |

**Field calibration (substitution method):**
1. Remove EUT from test area; position calibrated isotropic E-field probe at EUT geometric center location
2. Drive transmit antenna from signal generator → amplifier; adjust to achieve RS103 Table field level (dBV/m) per Army Ground at each frequency
3. Record forward power (dBm) at each frequency as calibration table
4. Remove field probe; place EUT in exact same position; apply same power levels

**Field polarization:** Test in both horizontal and vertical polarizations; worst case is used for pass/fail determination. EUT shall be irradiated from the face most likely to couple: typically front face (connector/display face) and cable entry face.

**Applied field level:** Per MIL-STD-461G RS103 Table, Army Ground (generally 10 V/m across most bands for Army Ground).

**Frequency step and dwell:**
| Range | Step | Dwell |
|---|---|---|
| 2 MHz – 30 MHz | ≤ 1/3 octave | ≥ 1 second |
| 30 MHz – 1 GHz | ≤ 1/3 octave | ≥ 1 second |
| 1 GHz – 40 GHz | ≤ 1/3 octave | ≥ 0.5 second |

**Modulation:** Apply 1 kHz amplitude modulation at 50% depth (per MIL-STD-461G RS103) — this exercises rectification-based susceptibility (AM envelope demodulation in sensitive circuits).

**Monitoring setup:**
- CAN-FD analyzer: monitor error frame count; pass/fail threshold: 0 errors during any 1-second dwell
- BMS fault register polled at ≥ 2 Hz
- Pack output voltage: oscilloscope, trigger on dropout > 5%
- For Case: AC output voltage (RMS) and inverter fault status monitored
- Personnel: all test personnel shall be behind RF shielding barrier or outside shielded room during RS103; remote monitoring via data link required

**Measurement procedure:**
1. Calibrate field at each frequency/polarization combination (without EUT)
2. Place EUT; apply field; step through frequencies
3. Monitor all EUT functional parameters at each step
4. If degradation observed: record frequency, level, degradation type; reduce level until no degradation; record susceptibility threshold
5. Change polarization; repeat full sweep
6. Change EUT face orientation; repeat for highest-risk face
7. Full functional check at end of test

**Data recorded:** Frequency, applied field level (V/m), polarization, EUT face orientation, transmit antenna, forward power (dBm), EUT response, CAN error count, BMS fault codes, output voltage deviation.

**Pass Criteria:** No loss of function, no BMS faults, no CAN-FD errors, Pack output voltage within ±5%, Case AC output within ±5% throughout all frequency sweeps, both polarizations, all EUT orientations.

---

## 6. EMCON Mode Verification

EMCON (Emission Control) mode is a hard requirement for ARES Pack. This is a separate compliance verification performed as a subset of CE106 and RE102:

| Verification Check | Measurement Method | Pass Criterion |
|---|---|---|
| BLE hardware disable | RE102 sweep at 2.4 GHz (horn antenna, 1 m); max-hold 60 s | No peak detectable at 2.4 GHz; < −80 dBm or noise floor |
| CAN-FD quiescent | CE102 measurement on CAN-FD cable during EMCON | No CAN traffic on cable (< ambient noise floor) |
| All RF sources suppressed | RE102 full sweep (10 kHz – 18 GHz) in EMCON mode | No emissions above RE102 Army Ground limit |
| EMCON mode activation time | Stopwatch from hardware switch actuation to RE102 null | Activation within 1 second of switch input |
| EMCON mode hardware override | Attempt software BLE re-enable via debug port; repeat RE102 spot check at 2.4 GHz | BLE remains suppressed regardless of software state |

---

## 7. Test Configuration Notes

- All tests performed in an accredited EMC test facility (shielded room per MIL-STD-461G Section 5.6 or OATS for frequencies > 1 GHz)
- EUT cable routing to be representative of field deployment: cable lengths and routing per ARES field installation drawing; all cables bonded to ground plane at the EUT end only
- CAN-FD termination: 120Ω resistors at each end of the test harness, as installed in field
- EUT chassis: bonded to test bench ground plane per MIL-STD-461G Section 5.7 via 25 mm wide copper strap, ≤ 100 mm length
- All emissions sweeps logged with continuous spectrum trace capture stored to file (CSV + screenshot) at each operating mode
- All correction factors (antenna factors, cable loss, LISN insertion loss) recorded in test report appendix

---

## 8. Required Equipment

| Equipment | Specification |
|---|---|
| EMC shielded test facility | Accredited; shielding effectiveness ≥ 100 dB, 10 kHz – 18 GHz |
| LISN — 5 μH | MIL-STD-461G CE101; ≥ 200A rated |
| LISN — 50 μH / 50Ω | MIL-STD-461G CE102; ≥ 200A rated |
| BCI probe | 10 kHz – 200 MHz; calibrated with fixture |
| Impulse generator | CS115 spec: ≤ 2 ns rise, 30 ns width |
| CDN (coupling/decoupling network) | CS116; 10 kHz – 100 MHz |
| Loop antenna (RE101/RS101) | 13.3 cm diameter, shielded; calibrated |
| Helmholtz coil (RS101) | Calibrated H-field generation; fits EUT |
| Rod antenna (RE102 LF) | 41 cm; calibrated with pre-amplifier |
| Biconical antenna | 20 MHz – 300 MHz; calibrated AF |
| LPDA antenna | 200 MHz – 1 GHz; calibrated AF |
| Standard gain horn | 1 – 18 GHz; calibrated AF |
| Standard gain horn (mm-wave) | 18 – 40 GHz; calibrated AF |
| EMI receiver / spectrum analyzer | 10 Hz – 18 GHz; CISPR 16-1 compliant; peak, Quasi-Peak, average detectors |
| Broadband RF amplifier | 2 MHz – 1 GHz; ≥ 100W for RS103 |
| TWT amplifier | 1 – 18 GHz; ≥ 20W for RS103 |
| Isotropic E-field probe | 2 MHz – 18 GHz; calibrated; for RS103 field calibration |
| Directional coupler | 2 MHz – 18 GHz; for RS103 forward power monitoring |
| CAN-FD analyzer | 1–8 Mbps; error frame counting; Kvaser or equivalent |
| Electronic load | > 6 kW @ 50.4V DC; programmable |
| Oscilloscope | ≥ 1 GHz bandwidth; for CS115 pulse verification |
| Near-field H-field probe set | For CE106 integrated antenna characterization |

---

## 9. Safety Precautions

- High-voltage DC (50.4V, 120A continuous): insulated tooling and barriers required in test facility; no exposed terminals during RF sweeps
- Inverter 120VAC output: physical barrier and GFCI protection required during RE102/RS103 testing
- RS103 RF field hazard: all personnel outside shielded room during RS103; remote monitoring only; RF hazard warning posted at chamber entry; maximum permissible exposure (MPE) assessment required for 10 V/m field level across 2–40 GHz
- BLE CE106: transmit power measurement required before CE106 to confirm safe RF exposure level at 1 m
- CS116 transient injection: high-voltage transients possible at CDN output; insulated leads required

---

## 10. Pass/Fail Summary

ARES Pack and Case pass TP-02 if:
1. All CE/RE measurements are at or below MIL-STD-461G limits with appropriate detector (Peak initial scan; Quasi-Peak on exceedances) and correction factors applied
2. All CS/RS tests produce no functional degradation — zero BMS faults, zero CAN-FD errors, output voltage within ±5% throughout injection/exposure
3. EMCON mode demonstrably suppresses all RF emissions below RE102 limits, and hardware EMCON cannot be overridden by software
4. All measurements are traceable: calibration certificates current, correction factors documented, ambient scans on record

---

## 11. References

- MIL-STD-461G, *Requirements for the Control of Electromagnetic Interference Characteristics of Subsystems and Equipment* (2015)
- CISPR 16-1, *Specification for Radio Disturbance and Immunity Measuring Apparatus*
- ARES Pack Firmware Specification (BLE, CAN-FD)
- ARES Case V2 System Requirements
- Contract FA94512590001
- TP-01 — MIL-STD-810 Environmental Test Plan
