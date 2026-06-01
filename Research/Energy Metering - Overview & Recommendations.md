# Home Assistant Energy Metering — Overview & Recommendations

**Date:** 2026-03-24  
**Goal:** Find energy metering products that integrate with Home Assistant, capture timestamped power usage data, and support a dashboard.

---

## Key Requirements
- Power usage with timestamps
- Home Assistant integration (ideally local, no cloud dependency)
- Dashboard support (HA Energy Dashboard)
- Circuit-level or whole-home monitoring

---

## Product Categories

There are two distinct tiers of products depending on how deep you want to go:

| Category | What it does | Notes |
|---|---|---|
| **CT Clamp Monitors** | Clamp sensors onto existing wires in your panel — monitoring only | Lower cost, non-invasive, no panel replacement |
| **Smart Panels / Breakers** | Replace your panel or breakers — monitoring + remote control | Higher cost, more invasive, more powerful |

---

## Quick Recommendation Summary

| Use Case | Pick |
|---|---|
| HA-first, local control, easy setup | **[[Energy Metering - CT Clamp Monitors\|Refoss EM16]]** |
| Max granularity, power user | **[[Energy Metering - CT Clamp Monitors\|IotaWatt]]** |
| Best app + solar net metering | **[[Energy Metering - CT Clamp Monitors\|Emporia Vue Gen 4]]** |
| 3-phase system | **[[Energy Metering - CT Clamp Monitors\|Shelly Pro 3EM]]** or **IAMMETER WEM3050T** |
| Budget single circuit | **[[Energy Metering - CT Clamp Monitors\|Shelly EM]]** |
| DIY many circuits | **[[Energy Metering - CT Clamp Monitors\|CircuitSetup + ESPHome]]** |
| New build / full panel replacement | **[[Energy Metering - Smart Panels\|SPAN Panel]]** |
| Retrofit with circuit control | **[[Energy Metering - Smart Panels\|Noble Carbon Breakers]]** |

---

## Full Comparison — All Products

| | SPAN Panel | Noble Carbon | Refoss EM16 | IotaWatt | Emporia Vue Gen 4 |
|---|---|---|---|---|---|
| **Installation** | Full panel replacement | Swap individual breakers | CT clamps | CT clamps | CT clamps |
| **Cost** | $3–5K installed | ~$400–500/kit | ~$130–160 | ~$400 | ~$200 |
| **Circuit control** | Yes | Yes | No | No | No |
| **Per-circuit monitoring** | Yes | Yes (selected) | Yes (16) | Yes (14) | Yes (16) |
| **HA integration** | HACS (local MQTT/eBus) | TBD | Native (local) | Native (local) | HACS (cloud) |
| **Local control** | Yes (Feb 2026+) | Yes | Yes | Yes | Partial |
| **Best for** | New builds | Retrofit + control | HA-first monitoring | Power users | App experience |

---

## Related Notes
- [[Energy Metering - CT Clamp Monitors]]
- [[Energy Metering - Smart Panels]]
- [[Energy Metering - HA Dashboard Setup]]
