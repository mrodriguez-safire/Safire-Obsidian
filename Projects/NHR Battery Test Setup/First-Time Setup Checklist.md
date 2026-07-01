---
type: checklist
project: NHR Battery Test Setup
title: First-Time Setup Checklist
date: 2026-06-25
status: draft
tags:
  - battery-testing
  - nhr-9200
  - checklist
  - setup
related:
  - "[[00 - Hub]]"
  - "[[NHR Setup Guide]]"
  - "[[480V Power and Electrical]]"
  - "[[Enerchron and Software Stack]]"
---

# First-Time Setup Checklist

Track progress bringing Safire's NHR stack online.

---

## Phase A — Mechanical & electrical (before software)

- [ ] **A1.** Confirm module types (4904/4912/4960) from front labels
- [ ] **A2.** Confirm AC voltage on nameplate matches plan (480V?)
- [ ] **A3.** Clearance: 24" front, 30" rear
- [ ] **A4.** Electrician: 480V 3-phase + ground → [[480V Power and Electrical]]
- [ ] **A5.** External disconnect/breaker installed
- [ ] **A6.** E-stop released; rear + front doors closed
- [ ] **A7.** Ethernet: PC → 9200 **bottom** RJ45
- [ ] **A8.** PC IP e.g. `192.168.0.10/24`
- [ ] **A9.** UUT leads connected only after low-voltage checkout
- [ ] **A10.** CAN rack → PC only (not 9200)

---

## Phase B — First power-on (09-0314 §3.1)

- [ ] **B1.** Facility breaker ON
- [ ] **B2.** ON/STANDBY → **ON**; within 10 s turn module breakers ON
- [ ] **B3.** All front panel breakers ON
- [ ] **B4.** Fans, relays, controller boot, **PowerPanel** starts
- [ ] **B5.** DSP LED blinking green (~1 Hz)
- [ ] **B6.** LAN LED solid on each module

---

## Phase C — Network & software

- [ ] **C1.** Web UI per module; Blink LED test
- [ ] **C2.** Document assigned IPs
- [ ] **C3.** Install PowerPanel-IVI → [[Enerchron and Software Stack]]
- [ ] **C4.** System Configurator → Search for Devices
- [ ] **C5.** Save/print configuration report
- [ ] **C6.** Install NI-XNET; verify CAN in MAX
- [ ] **C7.** Enerchron + nrAdvancedConfig → **Online**
- [ ] **C8.** Add 9200 + CAN in Enerchron

---

## Phase D — Validation

- [ ] **D1.** Open-circuit: limits set, no output without battery
- [ ] **D2.** Small battery/load: ≤1 A charge/discharge 60 s
- [ ] **D3.** CAN sniff: BMS heartbeat on expected port
- [ ] **D4.** Enerchron: 1 cycle @ C/10 with BMS log
- [ ] **D5.** Monitor facility voltage during regenerative discharge

---

## Phase E — Production readiness

- [ ] **E1.** Safety limits (OV/UV/OC/OP) in PowerPanel + Enerchron
- [ ] **E2.** User interlock wired if needed
- [ ] **E3.** Operator training: E-stop, rear door interlock
- [ ] **E4.** Backup System Configurator + Enerchron sequences

---

## Site configuration record (fill in)

```
Cabinet model: _______________
Module count / type: _______________
Nameplate VAC / A per phase: _______________
Control PC hostname: _______________
9200 subnet: 192.168.0.___
CAN rack model: _______________
NI-XNET version: _______________
Enerchron version: _______________
```

---

## Quick reference

```
POWER ON:  Facility ON → ON/STANDBY=ON → Breakers ON → PowerPanel
POWER OFF: Shutdown PowerPanel → Breakers OFF → STANDBY

480V 1-mod: 15A, 12 AWG, 13 A/phase
480V 3-mod: 15A/mod, 8 AWG, 38 A/phase

Default module IP force: DIP SW1 right → 192.168.0.2
Web password: password
```

---

## Related

- [[Open Items]]
- [[Troubleshooting and Safety]]
