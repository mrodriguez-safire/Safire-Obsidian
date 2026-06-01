# Energy Metering — CT Clamp Monitors

> Monitors only — no circuit control. Clamp sensors attach to existing wiring inside your panel. Non-invasive, no panel replacement needed.

← [[Energy Metering - Overview & Recommendations]]

---

## 🥇 Refoss EM16 / EM16P — *Best for Home Assistant*
- **Price:** ~$130–$160
- **Circuits:** 2× 200A mains + 16× 60A branch circuits
- **Protocol:** Wi-Fi, local API, MQTT, native HA integration (no flashing required)
- **Local control:** 100% local — no cloud required, works offline
- **Data storage:** 36 months on-device; hourly CSV export
- **Solar:** Zero Feed-In Automation (auto-triggers appliances on solar surplus)
- **Accuracy:** ±1%
- **ETL certified** (equivalent to UL for insurance compliance)
- **HA integration:** Native addon, no HACS needed
- **Cons:** App less polished than Emporia; newer product (launched Dec 2025), less community history
- **Verdict:** Best choice if you're running Home Assistant and want full local control
- **Buy:** https://www.amazon.com/dp/B0DJNV3GPR

---

## 🥈 IotaWatt — *Best for Power Users / DIYers*
- **Price:** ~$400
- **Circuits:** Up to 14 CT inputs
- **Protocol:** Wi-Fi, local web GUI, native HA integration
- **Local control:** Fully local, no cloud
- **Data:** Local storage, own web interface for historical data with timestamps
- **Accuracy:** High; better specs than Emporia
- **Handles:** Bidirectional CTs, complex 240V loads (both legs)
- **Cons:** More expensive; only 14 inputs; more configuration required
- **Verdict:** Best for technically inclined users who want maximum granularity and local data
- **Buy:** https://iotawatt.com

---

## 🥉 Emporia Vue Gen 4 (2026) — *Best App Experience*
- **Price:** ~$200
- **Circuits:** 2× 200A mains + 16× 50A branch circuits
- **Protocol:** Wi-Fi; local API available on newer firmware
- **Local control:** Partial — exposes local API but historically cloud-dependent; HA via HACS
- **Data:** Cloud-stored; 1-minute granularity to HA (not 1-second)
- **Solar:** Native net metering support
- **Accuracy:** ±2%
- **UL Listed**
- **Cons:** Cloud dependency; HA integration less reliable than Refoss; data leaves your network
- **Verdict:** Best if you want a polished app experience; less ideal for strict local HA use

---

## Shelly Pro 3EM — *Best for 3-Phase / European*
- **Price:** ~$80
- **Circuits:** 3-phase monitoring
- **Protocol:** Wi-Fi, local API, MQTT
- **Local control:** Yes, fully local
- **HA integration:** Excellent
- **Verdict:** Go-to for 3-phase setups or European users

---

## Shelly EM — *Budget Single/Dual Channel*
- **Price:** ~$30–40
- **Circuits:** 1–2 channels
- **Protocol:** Wi-Fi, local API
- **Verdict:** Good budget option for monitoring a single appliance or sub-panel

---

## IAMMETER WEM3050T — *3-Phase Without Cloud*
- **Price:** Mid-range
- **Circuits:** 3-phase or split-phase; up to 150A per phase
- **Protocol:** Wi-Fi, MQTT, Modbus, TCP; native HA integration
- **Local control:** Yes — no cloud subscription required
- **Verdict:** Good for 3-phase homes wanting cloud-free setup

---

## DIY: ESPHome CT Clamp + ATM90E32 (CircuitSetup)
- **Price:** Low (hardware only)
- **Circuits:** Up to 42 channels (CircuitSetup board)
- **Protocol:** ESPHome → HA native
- **Local control:** 100% local
- **Cons:** Requires flashing, soldering, maintenance
- **Verdict:** Best value for DIY-comfortable users wanting many circuits

---

## Links
- https://smarthomescene.com/top-picks/best-energy-meters-for-home-assistant/
- https://www.home-assistant.io/docs/energy/electricity-grid/
- https://smartwattflow.com/blog/home-assistant-energy-monitoring-guide
