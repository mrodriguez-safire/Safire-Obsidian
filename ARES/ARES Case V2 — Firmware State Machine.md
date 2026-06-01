---
title: ARES Case V2 — Firmware State Machine
date: 2026-04-20
author: Mario Rodriguez
tags:
  - ares
  - firmware
  - state-machine
  - case-v2
  - case-coordinator
type: design
status: draft
version: 0.1
project: ARES Case V2
linear:
  - SAF-49
  - SAF-50
  - SAF-51
  - SAF-52
  - SAF-53
  - SAF-54
  - SAF-57
  - SAF-59
  - SAF-60
related:
  - "[[Planning/ARES Case V2 — Requirements Structure]]"
  - "[[ARES/US-03 TACP Operator — HMI and Operator Awareness]]"
  - "[[ARES/US-01 TACP Operator — Power and Charge]]"
  - "[[ARES/US-02 Field Operator — Carry and Deploy]]"
---

# ARES Case V2 — Firmware State Machine

> **Purpose:** Defines the state machine governing ARES Case V2 firmware behavior — power modes, operator controls, fault handling, and pack coordination.
> **Owner:** Mario Rodriguez
> **Status:** DRAFT v0.1 — April 20, 2026
> **Requirements source:** [[Planning/ARES Case V2 — Requirements Structure]]

> [!important] Design Principle — Hardware Enforces Security, Firmware Enforces Logic
> BLACKOUT and EMCON modes are **hardware-enforced** via physical switches. Firmware reads these signals and adjusts behavior accordingly, but **cannot override them in either direction**. No software bug can re-enable light or RF in a denied environment. BLACKOUT and EMCON are **orthogonal mode flags** read from GPIO — not primary firmware states. See §5.

---

## 1. Main System State Machine

```mermaid
stateDiagram-v2
    direction TB

    [*] --> BOOT : Power applied

    BOOT --> COLD_START : temp < -40°C
    BOOT --> STANDBY : temp ≥ -40°C, init OK
    BOOT --> FAULT_CRITICAL : peripheral init failure

    COLD_START --> STANDBY : temp ≥ -40°C (heaters brought temp up)

    STANDBY --> ACTIVE : output_sw ON ∧ ≥1 pack COMMUNICATING
    STANDBY --> FAULT_WARNING : non-critical fault detected
    STANDBY --> SHUTDOWN : soft_shutdown_req

    ACTIVE --> STANDBY : output_sw OFF
    ACTIVE --> FAULT_WARNING : non-critical fault detected
    ACTIVE --> FAULT_CRITICAL : critical fault detected
    ACTIVE --> SHUTDOWN : soft_shutdown_req

    FAULT_WARNING --> ACTIVE : fault cleared (output_sw ON)
    FAULT_WARNING --> STANDBY : fault cleared (output_sw OFF)
    FAULT_WARNING --> FAULT_CRITICAL : fault escalates

    FAULT_CRITICAL --> STANDBY : fault cleared ∧ manual operator reset

    SHUTDOWN --> OFF : sequence complete
    OFF --> [*]
```

> [!note] Charging is not a separate state
> AC/DC/solar charging input is detected as an **internal flag** within STANDBY and ACTIVE states. The charger controller activates independently of output state, enabling simultaneous charge + discharge. See §4.

---

## 2. State Definitions

| State | Description | Outputs | Heaters | CAN | E-Paper |
|---|---|---|---|---|---|
| `BOOT` | MCU init, CAN-FD bus start, pack enumeration, peripheral checks, temperature read | **Inhibited** | Off | Starting | Splash / blank |
| `COLD_START` | Temp < –40°C. Heaters active. Outputs inhibited until thermal threshold met. Operator sees heating progress. | **Inhibited** | **Active** | Polling | "HEATING — [T °C] → –40°C" |
| `STANDBY` | System ready. All checks passed. Outputs OFF. Monitoring packs via CAN. Awaiting output switch. | Off | Auto | Polling | Pack 1 SoC · Pack 2 SoC · Temp · "STANDBY" |
| `ACTIVE` | Output switch ON. Inverter enabled. USB-C PD enabled. Nett Warrior port live. | **On** | Auto | Polling | Pack 1 SoC · Pack 2 SoC · Load W · "ACTIVE" |
| `FAULT_WARNING` | Non-critical fault. Output **continues**. Persistent fault icon on e-paper. No audible/RF alert. | Continues | Auto | Polling | ⚠ Fault icon · SoC · Fault code |
| `FAULT_CRITICAL` | Critical fault. **All outputs disabled** for safety. Manual reset required. | **Off** | Off | Polling | ⛔ "FAULT [code] — OUTPUTS DISABLED" |
| `SHUTDOWN` | Graceful shutdown sequence. Ramp down outputs. Flush logs to NVM. Discharge bus capacitors. | Ramping | Off | Stopping | "SHUTTING DOWN…" |
| `OFF` | No MCU power. Hard disconnect switch opened. Firmware not running. | Off | Off | Off | *E-paper retains last frame indefinitely* |

---

## 3. Pack Slot State Machine

The Case Coordinator (SAF-52) manages each of the two pack slots **independently** via CAN-FD. Each slot runs its own sub-state machine. Slot identity is determined by **hardware pin encoding** at the connector — no firmware address assignment.

```mermaid
stateDiagram-v2
    direction LR

    [*] --> EMPTY

    EMPTY --> DETECTING : pack insertion detected (contact / GPIO edge)
    DETECTING --> COMMUNICATING : CAN-FD heartbeat received from pack
    DETECTING --> EMPTY : no CAN response within 500 ms timeout

    COMMUNICATING --> HOT_SWAP : CAN heartbeat lost unexpectedly
    HOT_SWAP --> COMMUNICATING : heartbeat restored within 2 s window
    HOT_SWAP --> EMPTY : 2 s timeout expires (pack confirmed removed)

    COMMUNICATING --> SLOT_FAULT : pack BMS reports fault OR CAN error rate exceeds threshold
    SLOT_FAULT --> COMMUNICATING : fault cleared (pack reports nominal)
    SLOT_FAULT --> EMPTY : pack physically removed
```

### Pack Slot State Definitions

| State | Description | Contributes to Output | Firmware Action |
|---|---|---|---|
| `EMPTY` | No pack detected. Slot contact open or no CAN response. | No | Disable slot CAN address. Update e-paper slot indicator. |
| `DETECTING` | Pack mechanically inserted. Awaiting CAN handshake. | No | Start CAN enumeration. 500 ms watchdog. |
| `COMMUNICATING` | Pack on CAN bus. SoC, voltage, current, temp reporting nominal. | **Yes** | Poll at configured interval. Feed telemetry to e-paper and EOS. |
| `HOT_SWAP` | Brief CAN loss during swap. Output continues on remaining slot. | Suspended | Start 2 s watchdog. Do NOT raise FAULT_WARNING yet. Sustain output from other slot. |
| `SLOT_FAULT` | Pack or CAN reporting error. | **Suspended** | Log fault. Raise `FAULT_WARNING` in main FSM. Display fault icon. |

> [!important] Hot-Swap Rule (SAF-60)
> A `HOT_SWAP` on one slot **must not** trigger a system-level `FAULT_WARNING`. It only escalates if:
> - Both slots enter `HOT_SWAP` simultaneously, **or**
> - The 2 s watchdog expires and the slot transitions to `EMPTY` with no remaining pack in `COMMUNICATING`
>
> Output continuity depends entirely on the **remaining pack** sustaining load through the transition window. The pre-charge circuit in the COTS BMS handles the voltage blip.

---

## 4. Charging Behavior

Charging is **orthogonal** to the main state machine. The charge controller activates whenever input power is detected, regardless of whether the system is in STANDBY or ACTIVE.

```
// Pseudo-code — runs in main loop / interrupt context
if (charge_input_present()) {
    enable_charge_controller();
    apply_charge_mode(operator_selection); // CASCADE or SIMULTANEOUS
    update_epaper_charge_indicator();
}

if (output_sw == HIGH && state == ACTIVE) {
    enable_inverter();
    enable_usbc_pd();
}
// Both can be true at once — simultaneous charge + discharge is expected and supported
```

### Charging Modes (Operator-Selectable via Interior Panel)

| Mode | Behavior | Use Case |
|---|---|---|
| **CASCADE** | Charge Pack 1 to full before starting Pack 2 | Maximizes one pack availability for hot-swap during charging |
| **SIMULTANEOUS** | Charge both packs at equal rate | Fastest overall charge time when mission timeline allows |

---

## 5. Orthogonal Mode Flags (Hardware-Governed)

These are **not firmware states**. They are GPIO-read hardware switch positions that the firmware reads on each cycle. The firmware cannot assert or de-assert these flags — the hardware switch is the only authority.

| Flag | GPIO Source | When Asserted | Firmware Response |
|---|---|---|---|
| `BLACKOUT_HW` | Blackout toggle switch | All case light emission disabled | Kill all LED drivers. Disable e-paper front light. Do **not** write new e-paper frames (retains last frame at zero power). Log transition. |
| `EMCON_HW` | EMCON toggle switch | All RF emission disabled | Stop BLE stack. Do not re-init BLE while flag is HIGH. CAN (internal wired) **unaffected**. On flag de-asserted: re-init BLE stack — **no reboot required**. Log transition. |
| `OUTPUT_SW` | Output enable hard switch | Outputs enabled | Drives STANDBY → ACTIVE transition (and reverse). Hard switch — firmware reads edge only. |
| `HARD_DISCONNECT` | Main battery cutoff | Full system power removed | MCU loses power. Firmware not involved. E-paper retains last frame. |

### Mode Interaction Matrix

| Condition | E-Paper | LEDs | BLE | CAN | AC Output | USB-C |
|---|---|---|---|---|---|---|
| ACTIVE, nominal | Live updates | On (per config) | Active | Active | **On** | **On** |
| BLACKOUT only | Static (last frame) | **Off** | Active | Active | On | On |
| EMCON only | Live updates | On (per config) | **Off** | Active | On | On |
| BLACKOUT + EMCON | Static (last frame) | **Off** | **Off** | Active | On | On |
| FAULT_CRITICAL | "FAULT [code]" | Fault LED* | Active | Active | **Off** | **Off** |
| BLACKOUT + FAULT_CRITICAL | Fault icon (static) | **Off**\* | Active | Active | **Off** | **Off** |

> \* Whether a fault indicator LED activates in BLACKOUT mode is an **open question** — see §8, OQ-03.

---

## 6. Fault Classification

| Severity | Trigger Examples | Output | Display | Escalation |
|---|---|---|---|---|
| **WARNING** | Single-pack CAN loss, temp approaching limit, current anomaly within safe range, SoC < 10% on both packs | **Continues** | Persistent ⚠ icon + fault code on e-paper. No audible/RF in EMCON or BLACKOUT. | May escalate to CRITICAL if unresolved |
| **CRITICAL** | Cell overvoltage, thermal runaway indicator, overcurrent beyond BMS limits, both packs CAN lost | **Disabled** | ⛔ "FAULT [code] — OUTPUTS DISABLED". No audio/RF in EMCON or BLACKOUT. | Operator manual reset required to return to STANDBY |

### Fault Code Table (v0.1 — subject to revision)

| Code | Description | Severity | Tickets |
|---|---|---|---|
| F01 | Pack 1 CAN communication loss | WARNING | SAF-52, SAF-57 |
| F02 | Pack 2 CAN communication loss | WARNING | SAF-52, SAF-57 |
| F03 | Both packs CAN communication loss | **CRITICAL** | SAF-52, SAF-57 |
| F04 | Pack 1 over-temperature (BMS reported) | WARNING → CRITICAL | SAF-57, SAF-59 |
| F05 | Pack 2 over-temperature (BMS reported) | WARNING → CRITICAL | SAF-57, SAF-59 |
| F06 | Output overcurrent | **CRITICAL** | SAF-54, SAF-57 |
| F07 | Inverter fault | **CRITICAL** | SAF-57 |
| F08 | Case internal temperature out-of-range | WARNING → CRITICAL | SAF-57, SAF-59 |
| F09 | BMS fault via CAN (pack-reported) | WARNING or CRITICAL (per BMS) | SAF-52, SAF-57 |
| F10 | Low SoC — both packs < 10% | WARNING | SAF-56, SAF-57 |
| F11 | Charge controller fault | WARNING | SAF-57 |
| F12 | BOOT peripheral init failure | **CRITICAL** | SAF-57 |

---

## 7. E-Paper Display Content by State (SAF-49)

Content is written to the display on state transitions and on significant telemetry change events. In `BLACKOUT_HW` mode, the display is **not updated** — it retains the last written frame indefinitely at zero power draw.

| State | Display Content |
|---|---|
| `BOOT` | Safire / ARES splash screen |
| `COLD_START` | "HEATING" · Current temp · Target temp · Heater status indicator |
| `STANDBY` | Pack 1 SoC % · Pack 2 SoC % · Case temp · Charge input indicator · "STANDBY" · Fault icon (if active) |
| `ACTIVE` | Pack 1 SoC % · Pack 2 SoC % · Active load (W) · Case temp · Charge input indicator · "ACTIVE" · Fault icon (if active) |
| `FAULT_WARNING` | Pack SoCs · ⚠ "WARN" · Fault code · Description (short) · Case temp |
| `FAULT_CRITICAL` | ⛔ "FAULT" · Fault code · "OUTPUTS DISABLED" · "Reset required" |
| `SHUTDOWN` | "SHUTTING DOWN…" → final SoC snapshot |
| `OFF` (retained) | Last written frame — typically STANDBY or ACTIVE snapshot |

---

## 8. Open Questions

| # | Question | Impact | Owner |
|---|---|---|---|
| OQ-01 | Hot-swap maximum acceptable output interruption (ms)? Determines whether COTS BMS pre-charge is sufficient or if additional hold-up cap is needed. | REQ-PWR-005, SAF-60 | Shaw + Mario |
| OQ-02 | Does EMCON apply to CAN bus? Assumption: no — CAN is wired, internal, not RF. Confirm explicitly. | SAF-52, SAF-53 | Shaw / 3rd ASOS |
| OQ-03 | Should a fault indicator LED illuminate in BLACKOUT mode during FAULT_CRITICAL? Is any audible alert ever acceptable (non-EMCON, non-BLACKOUT)? | SAF-50, SAF-57 | Shaw / 3rd ASOS |
| OQ-04 | Can operator manually reset FAULT_CRITICAL from the case panel, or must it go through EOS? | SAF-57 | Shaw / Product |
| OQ-05 | Maximum acceptable e-paper update latency after pack swap? (Proposal: ≤ 5 s) | SAF-49, NFR-03 | Engineering |
| OQ-06 | OTA firmware update path — USB-C tethered only, or BLE when EMCON not active? | SAF-58 | Engineering |
| OQ-07 | COLD_START inhibit threshold — is –40°C correct, or should a higher threshold (e.g. –20°C) be used for faster operator readiness at cost of reduced peak capacity? | SAF-59, REQ-MOB-002 | Engineering / Shaw |
| OQ-08 | Nett Warrior port — does it stay live during BLACKOUT mode? During FAULT_CRITICAL? (Assumption: NW is power-only, stays live in BLACKOUT; cut in FAULT_CRITICAL. Confirm.) | SAF-53, REQ-PWR-003 | Shaw + Mario |

---

## 9. Traceability

| State / Behavior | Requirement(s) | Linear Ticket |
|---|---|---|
| E-paper display content, SoC rendering, state feedback | REQ-HMI-001, FR-28–30 | SAF-49 (UI) |
| BLACKOUT mode — light kill, e-paper static retain | REQ-HMI-002, FR-31–34 | SAF-50 (Night Watch / Blackout) |
| SHUTDOWN state — graceful soft shutdown sequence | REQ-HMI-004 | SAF-51 (Shutdown) |
| Main FSM, pack slot FSM, CAN-FD coordination, slot addressing | REQ-COM-001, REQ-COM-002, FR-45–48 | SAF-52 (Case Coordinator) |
| EMCON mode — BLE hardware kill, no-reboot restore | REQ-HMI-003, FR-35–38 | SAF-53 (Communications) |
| Output enable/disable, inverter control, USB-C PD gating | REQ-PWR-001, REQ-PWR-006 | SAF-54 (Output Enable) |
| EOS integration when not in EMCON | FR-49–50 | SAF-55 (EOS Integration) |
| SoC / SoH display content, F10 low-SoC fault | REQ-COM-001, FR-45 | SAF-56 (SOC/SOH/SOP) |
| Fault detection, classification, e-paper notification, no audible/RF in EMCON/BLACKOUT | REQ-HMI-005, FR-41–44 | SAF-57 (Fault Handling) |
| OTA firmware update | REQ-COM-003 | SAF-58 (Firmware Updates) |
| Pack telemetry polling, temp/volt/current, COLD_START heater control | REQ-COM-001, REQ-MOB-002, FR-45 | SAF-59 (Monitoring) |
| Hot-swap detection, slot FSM, output continuity during swap | REQ-PWR-005, FR-48 | SAF-60 (Hot Swappable Behavior) |
