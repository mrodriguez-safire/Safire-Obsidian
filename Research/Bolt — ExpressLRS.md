---
title: "Bolt research — ExpressLRS"
date: 2026-04-02
type: research
status: skimmed
project: Bolt
tags:
  - bolt-research
  - expresslrs
  - lora
  - telemetry
  - rc-link
  - drone
related:
  - "[[Bolt Dev]]"
  - "[[Bolt Hardware - Meeting Notes & Action Items]]"
sources_reviewed:
  - "https://www.expresslrs.org/quick-start/getting-started/"
  - "https://www.expresslrs.org/quick-start/binding/"
  - "https://www.expresslrs.org/quick-start/receivers/wiring-up/"
  - "https://www.expresslrs.org/quick-start/pre-1stflight/"
  - "https://www.expresslrs.org/info/telem-bandwidth/"
  - "https://www.expresslrs.org/info/signal-health/"
  - "https://www.expresslrs.org/hardware/hardware-selection/"
  - "https://www.expresslrs.org/hardware/special-targets/diy-rx/"
  - "https://www.radiomasterrc.com/products/ers-cu01-real-time-current-sensor-for-compatible-expresslrs-pwm-receivers"
---

Hub: [[Bolt Dev]]

# Bolt research — ExpressLRS (one-pager)

**What it is:** [ExpressLRS](https://www.expresslrs.org/) — open-source **RC link** (handset ↔ onboard RX, usually **CRSF** to a flight controller). **LoRa** is used on **868/915 MHz** and some **2.4 GHz** modes; higher rates use **FLRC/FSK**. **Not** mesh fleet telemetry to a cloud; **not** EOS/Storm.

**Why Bolt cares:** Same **constrained PHY + telemetry budgeting + field UX** problems as Bolt’s **LoRa → Storm → EOS** path. Treat ELRS as **reference patterns and dev shortcuts**, not the product architecture.

---

### Documentation takeaways (inspiration only)

| Topic | Borrow for Bolt |
|--------|------------------|
| **LoRa ladder** ([signal health](https://www.expresslrs.org/info/signal-health/)) | Slower air rate ↔ better sensitivity; **profiles** (marginal / normal / lab) instead of one fixed cadence. |
| **Telemetry bps** ([telem bandwidth](https://www.expresslrs.org/info/telem-bandwidth/)) | At low LoRa rates, **DATA can be tens of bps** — size **offline buffers**, **backfill**, and EOS **staleness** expectations to the PHY + mesh overhead. |
| **LINK vs DATA slots** | Reserve a **thin health stream** (time, seq, alive) before **fat backfill**; mirrors their LINK-stats vs advanced telemetry split. |
| **LQI vs RSSI** | **Packet success first** for “does it work”; RSSI vs **sensitivity limit** = cliff warning — aligns with **out-of-range vs dead** ([[US-02 Squadron Commander]]). |
| **915 vs 2.4** | Sub-GHz **penetration vs ISM clutter**; 2.4 **antenna size vs WiFi** — deployment checklist, not a band recommendation. |
| **Configurator targets** ([getting started](https://www.expresslrs.org/quick-start/getting-started/)) | **Qualified hardware allowlists** ≈ Bolt’s **few standard SKUs** vs infinite custom. |
| **Bind + LED** ([binding](https://www.expresslrs.org/quick-start/binding/), [wiring](https://www.expresslrs.org/quick-start/receivers/wiring-up/)) | **Blink lexicon**, bootloader vs bind confusion, semver **compatibility gates** — useful for **LED + long-press reset** and support playbooks. |
| **CRSF UART** | Two logical directions on one UART: **RC down**, **telemetry up** — analogy only; your sink is **EOS**, not a handset. |
| **Pre-flight / bench** ([pre-1stflight](https://www.expresslrs.org/quick-start/pre-1stflight/)) | Fixed distance, low power, expected RSSI band — **repeatable RF smoke test** for lab. |
| **Critical vs lazy channels** | Arm on every packet vs other AUX — map to **V/I + time tight**, diagnostics **best-effort**. |

**Caveat:** ELRS MAC is **paired, RC-dominated**. Bolt is **telemetry-first, many-to-few, mesh** — take **math and UX**, not **packet formats**.

---

### Hardware: COTS, 915 MHz, V+I, custom firmware

- **No “ELRS Inc.”** — boards come from **BetaFPV, Happymodel, RadioMaster, Matek, Namimno**, etc.; ELRS is **firmware + targets** ([hardware selection](https://www.expresslrs.org/hardware/hardware-selection/), [DIY RX](https://www.expresslrs.org/hardware/special-targets/diy-rx/)).
- **915 MHz example stack:** **Semtech SX127x + ESP8285/ESP32** (e.g. RadioMaster **Bandit BR1** class RX, **Bandit** TX modules). **Most** popular RadioMaster SKUs (**RP3, ER series, many Rangers**) are **2.4 GHz** — **pick Bandit / 900 MHz explicitly** for sub-GHz.
- **Custom firmware:** Generally **yes** — replace the ESP image and drive **SX127x over SPI** (pin map per SKU; **ESP8285** is tight on RAM). **Won’t talk to stock ELRS** unless you implement their protocol — fine for **Bolt mesh experiments**.
- **Investor / timeline angle:** **COTS 915 LoRa module** + **custom firmware** to prove **mesh + EOS narrative** while **custom Bolt PCB** proceeds in parallel — credible if metering is honest (see below).

**Voltage + current on “ELRS” boards:** There is **no common single-nano-RX** that is a full **pack wattmeter** (shunt **I** + accurate **V**). Typical patterns: **UART ELRS RX + flight controller** (FC sends **V/I** over CRSF — **I is on the FC**, not the RX); **PWM RX with V only** (e.g. RadioMaster **ER8** — external pack sense, no native shunt **I**). **Closest ELRS-*ecosystem* V+I:** RadioMaster **[ERS-CU01](https://www.radiomasterrc.com/products/ers-cu01-real-time-current-sensor-for-compatible-expresslrs-pwm-receivers)** — **inline** I+V module into **ER6/ER8/ER8G** (telemetry to **EdgeTX**); **two boxes**, and listed companions are **2.4 GHz**, not Bandit 915. **Matek ELRS** boards often expose a **Curr** pad for **0–3.3 V from an external hall sensor**, not an integrated shunt.

**Practical Bolt dev:** Plan **915 module (or ESP32+SX1276 [DIY](https://www.expresslrs.org/hardware/special-targets/diy-rx/)) + separate metering** (e.g. **INA226/INA228** or qualified shunt front-end) unless you accept **FC-sourced** I for bench only.

---

### Internal actions (optional)

Publish a **Bolt telem budget table** (air rate × interval × bytes → bps + catch-up time); ship a **one-page LED / state card**; maintain **FW compatibility matrix** (Bolt ↔ Storm ↔ EOS).

---

*Changelog: 2026-04-02 — Merged doc review + LoRa notes + hardware/RadioMaster/915/V+I/COTS findings; condensed to one-pager.*
