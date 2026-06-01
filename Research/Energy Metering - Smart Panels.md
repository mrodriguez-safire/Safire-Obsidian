# Energy Metering — Smart Panels & Smart Breakers

> Monitoring + remote circuit control. Either replace your entire panel (SPAN) or swap individual breakers (Noble Carbon). More invasive and expensive than CT clamp monitors, but gives you control in addition to monitoring.

← [[Energy Metering - Overview & Recommendations]]

---

## SPAN Panel — *Smart Electrical Panel Replacement*
*Featured in: "The Breakthroughs My Net Zero Home Is Missing" — Undecided with Matt Ferrell (Mar 24, 2026) at 8:42*

- **Price:** ~$3,000–4,500 installed
- **Models:** MAIN 32 (most mature), MAIN 40 / MLO 48 (Gen3, newer)
- **Circuit monitoring:** Per-circuit real-time power + energy with timestamps
- **Solar/battery:** Native integration for solar net metering and battery backup
- **HA integration:** HACS integration (SpanPanel/span repo) — communicates over local network via SPAN's official eBus/MQTT framework (as of firmware r202603, Feb 2026)
- **Local control:** Yes — SPAN API (public beta Feb 2026) enables fully local, on-premise access. SPAN Home On-premise is a local browser dashboard that also runs on the LAN
- **Matt Ferrell uses:** Two SPAN panels in his net zero home

### Caveats
- MAIN 32 has the most mature HA integration
- MAIN 40 / MLO 48 use a different gRPC-based protocol — a community-built integration exists but is newer (Feb 2026)
- Old undocumented MAIN 32 APIs deprecated Dec 31, 2026 — must migrate to supported eBus integration
- SPAN API and SPAN Home On-premise expected for MAIN 40 / MLO 48 in second half of 2026

### Best for
New construction or full panel replacement — gives you the most complete picture with per-circuit control AND monitoring built in.

### Links
- https://www.span.io
- https://github.com/SpanPanel/span (HA integration)
- https://www.span.io/blog/introducing-span-api-and-span-home-on-premise-public-beta

---

## Noble Carbon Smart Breakers — *Retrofit Smart Breakers*
*Featured in: "The Breakthroughs My Net Zero Home Is Missing" — Undecided with Matt Ferrell (Mar 24, 2026) at 9:11*

- **Price:** ~$400–500 for a starter kit (4 breakers + hub); early-access deposit $400
- **Retail:** $500 full kit
- **Availability:** Shipping in 2026 (taking deposits now — fully refundable)
- **Compatibility:** Fits 10 out of 11 US residential panels; drop-in replacement
- **Sizes:** Tandem and 2-pole, 15A–60A
- **Features:** Per-circuit monitoring and control, dynamic load balancing, scheduling, local physical switches (work without internet)
- **HA integration:** Not yet confirmed — product is pre-shipping; no official HA integration documented yet
- **Mentioned as:** A retrofit alternative to SPAN — smart panel functionality without replacing the whole panel

### Best for
Retrofitting an existing panel without replacing it; monitoring and controlling only the circuits you care about (HVAC, EV charger, water heater, dryer, etc.)

### Links
- https://noblecarbon.io
- https://noblecarbon.io/get-noble/ (deposit/order page)

---

## SPAN vs Noble Carbon vs CT Clamp — Comparison

| | SPAN Panel | Noble Carbon | Refoss EM16 / IotaWatt |
|---|---|---|---|
| **Installation** | Full panel replacement | Swap individual breakers | CT clamps on existing panel |
| **Cost** | $3–5K installed | ~$400–500/kit | $130–400 |
| **Circuit control** | Yes (remote on/off) | Yes (remote on/off) | No |
| **Per-circuit monitoring** | Yes | Yes (selected circuits) | Yes (all circuits) |
| **HA integration** | HACS (local MQTT/eBus) | TBD | Native (local) |
| **Local control** | Yes (Feb 2026+) | Yes (physical switches) | Yes |
| **Best for** | New builds, full replacement | Retrofit, selective circuits | Monitoring-only, any panel |
