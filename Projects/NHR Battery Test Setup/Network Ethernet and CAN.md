---
type: project-doc
project: NHR Battery Test Setup
title: Network Ethernet and CAN
date: 2026-06-25
status: draft
tags:
  - battery-testing
  - nhr-9200
  - ethernet
  - can-bus
  - ni-xnet
  - bms
related:
  - "[[00 - Hub]]"
  - "[[Equipment Architecture]]"
  - "[[ComBat Util and BMS CAN Notes]]"
  - "[[Enerchron and Software Stack]]"
  - "[[Meetings/2026-04-27T12-34-Danny-Hand-Off]]"
---

# Network, Ethernet, and CAN

---

## 9200 Ethernet (IVI/LXI)

- **100BASE-T** private network
- Default subnet: **192.168.0.xxx** (static at factory)

### Rear panel RJ45 ports

| Port | Use |
|------|-----|
| **Top** | Controller management / IT isolation |
| **Bottom two** | Auto-MDIX switch — **connect external PC here** |

> Do **not** put NHR instruments on corporate LAN (manual §8.2). Use dedicated NIC or isolated router.

---

## Module IP configuration (Appendix A, 09-0314)

**Force default IP (one module at a time):**

1. Rear DIP switch **1 → RIGHT** → forces **192.168.0.2**
2. Power-cycle, configure via browser, return switch **LEFT**

**Web UI:**

1. PC on `192.168.0.x` (x ≠ module IP)
2. Browse `http://192.168.0.2`
3. **LAN Configuration** → Manual/DHCP/Auto IP
4. Default password: **`password`**
5. **Blink LED** to confirm correct module

| DIP SW | Left | Right |
|--------|------|-------|
| 1 | Normal | Force 192.168.0.2 |
| 3 | Normal config | Ignore flash config |

---

## NHR System Configurator (required)

**Start → NH Research → System Configurator**

1. **Autofill → Setup** — add **EthernetHost Port**
2. Set **Online** mode
3. **Autofill → Search for Devices**
4. Assign logical names (`DC PM 1`, …)
5. Save as default

Unconfigured modules **won't respond** to IVI/LabVIEW/Enerchron.

Tracks modules by **MAC address**, not IP.

Also see [[Enerchron and Software Stack#Port Configurator]] — Tal/consultants reference "Port Configurator" + "System Configurator" for NHR IVI naming.

---

## CAN rack (8 ports) — BMS only

**Not connected to 9200.**

| Item | Detail |
|------|--------|
| Likely HW | NI cDAQ + 8× NI-9862 |
| Driver | NI-XNET (`D:\Safire\BMS SW\ni-xnet_26.3_online.exe`) |
| Software | Enerchron CAN plugin, ComBat Util, LabVIEW |

### Orchestration model

```
Enerchron: "Charge 50A until BMS reports 4.1 V/cell"
  ├── Ethernet → 9200 (power)
  └── NI-XNET → BMS (telemetry)
```

### NI-9862 wiring basics

- CAN_H, CAN_L twisted pair to BMS
- COM = reference ground
- VSUP: 9–30 VDC external (UL LPS supply)
- 120 Ω termination at bus ends if needed

### Site verification

1. Photo rack labels (cDAQ-917x, NI-9862)
2. **NI MAX** → Devices and Interfaces
3. Trace cable to **control PC**, not 9200

---

## Enerchron CAN plugin

- Requires **NI-XNET** installed first
- Error `Unable to load DLL "NIXNET.dll"` → install NI-XNET (NI KB `kA0VU0000004Kg50AE`)
- Assign CAN database per device in Sequence Editor

---

## Multi-cabinet E-stop

Rear **P10** connector (Switchcraft 05CL5MX) daisy-chains E-stop. Jumper pins 1–2 required for standalone cabinet.

---

## Related

- [[ComBat Util and BMS CAN Notes]]
- [[Meetings/2026-04-27T12-34-Danny-Hand-Off]] — CAN, DBC, heartbeat RE
- [[ARES/ARES Battery Pack — BMS Sourcing]] — pack BMS selection
