---
tags:
  - drone
  - project
  - hub
created: 2026-05-23
updated: 2026-05-23
status: active
phase: "Phase 1 — Minimal Manual Flight"
type: project-hub
related:
  - "[[Builds/Drone Build/Drone Build]]"
  - "[[Builds/Drone Build/Drone Setup]]"
---

# 🛩 Drone Build — Project Hub

> **Mission:** Build a long-endurance autonomous drone capable of waypoint missions, HD video transmission, and multi-link communications (4G LTE, LoRa, WiFi, RC).

---

## 🎯 Goals

| Goal | Status |
|------|--------|
| Long flight time (efficiency-first design) | 🔵 In Progress |
| Manual RC flight | 🔵 In Progress |
| Autonomous takeoff & landing | ⬜ Planned |
| Waypoint mission capability | ⬜ Planned |
| HD video transmission | ⬜ Planned |
| Full-duplex communications | ⬜ Planned |
| 4G LTE connectivity | ⬜ Planned |
| LoRa link | ⬜ Planned |
| WiFi connectivity | ⬜ Planned |
| RC control (traditional radio) | 🔵 In Progress |

---

## 🗂 Project Phases

### ✅ Phase 1 — Minimal Manual Flight
*Get it in the air under RC control with basic stabilization. No GPS, no autonomy yet.*
- [ ] Finalize frame (Tarot 650)
- [ ] Finalize motors (PRO 4215-380kv)
- [ ] Confirm ESC wiring approach (2x dual vs 4x individual)
- [ ] Select props (13–15" carbon fiber)
- [ ] Select flight controller (ArduCopter-compatible — Pixhawk 6C or Matek H743)
- [ ] Select battery (6S Li-Ion, 10–15,000mAh)
- [ ] Select power distribution
- [ ] Select RC transmitter (RadioMaster TX16S or Boxer)
- [ ] Select RC receiver (ELRS — match to TX)
- [ ] First hover test

### Phase 2 — Autonomous Flight & Navigation
*GPS position hold, autonomous takeoff/landing, waypoint missions.*
- [ ] Select GPS/compass module (M9N or M10)
- [ ] Select onboard computer (RPi 5, Orange Pi 5, or Jetson Orin Nano)
- [ ] Select ground telemetry radio (SiK 915MHz or RFD900)
- [ ] Configure ArduCopter with GPS
- [ ] Autonomous takeoff & landing tested
- [ ] Waypoint mission tested

### Phase 3 — Multi-Link Communications
*Full-duplex comms stack: LTE + LoRa + WiFi + RC.*
- [ ] 4G LTE module selected & integrated
- [ ] MAVLink-over-LTE bridge configured
- [ ] LoRa telemetry fallback operational
- [ ] WiFi local link active
- [ ] Full-duplex bidirectional comms confirmed

### Phase 4 — HD Video
*Live HD video downlink to ground station.*
- [ ] Camera selected & mounted
- [ ] GStreamer pipeline or VOXL streamer configured
- [ ] Ground station receiving live feed
- [ ] Latency acceptable for ops use

### Phase 5 — Integration & Endurance Testing
*All systems working together, flight time benchmarked.*
- [ ] All comms links active simultaneously
- [ ] Waypoint mission with live video
- [ ] Max flight time benchmarked
- [ ] Failure mode testing (link loss, GPS loss)

---

## 🔩 Parts — Phase 1 Summary

> Full parts list with all phases in [[Builds/Drone Build/Drone Build]].

| Component | Selection | Status |
|-----------|-----------|--------|
| Frame | Tarot 650 Carbon Fiber | ✅ Selected |
| Motors (x4) | PRO 4215-380kv (6–12s) | ✅ Selected |
| ESCs | Hobbywing XRotor Pro 40A COB (x2) | ✅ Selected |
| Props | TBD — 13–15" carbon fiber | ⬜ Needed |
| Flight Controller | TBD — Pixhawk 6C or Matek H743 | ⬜ Needed |
| Battery | TBD — 6S Li-Ion 10–15,000mAh | ⬜ Needed |
| Power Distribution | TBD | ⬜ Needed |
| RC Transmitter | TBD — RadioMaster TX16S or Boxer | ⬜ Needed |
| RC Receiver | TBD — ELRS (match to TX) | ⬜ Needed |

---

## ⚠️ Known Design Issues & Open Questions

| # | Issue | Severity | Resolution |
|---|-------|----------|------------|
| 1 | Flight controller not selected — pick ArduCopter-compatible now to avoid swap in Phase 2 | 🔴 High | Pixhawk 6C or Matek H743 |
| 2 | Battery not selected — most critical factor for flight time goal | 🔴 High | 6S Li-Ion strongly preferred |
| 3 | ESC wiring: 2x dual COB or 4x individual? Confirm before ordering more | 🟡 Medium | TBD |
| 4 | Onboard computer weight/power draw must be budgeted before Phase 2 selection | 🟡 Medium | TBD in Phase 2 |
| 5 | Multi-link comms adds weight — needs weight budget before Phase 3 | 🟡 Medium | Address in Phase 2 |
| 6 | Previous VOXL/Modal platform explored — carry forward or pivot? | 🟡 Medium | Decision pending |

---

## 🧠 Key Decisions Log

| Date | Decision | Rationale |
|------|----------|-----------|
| — | Frame: Tarot 650 | Large platform for long flight time & payload capacity |
| — | Motors: 4215-380kv | Efficient for 13–15" props on 6–12s |
| — | ESCs: Hobbywing XRotor 40A | Reliable, known brand |
| — | Build order: manual flight first | Validate hardware before adding autonomy complexity |
| — | Battery: target 6S Li-Ion | Better energy density & cycle life vs LiPo at this scale |

---

## 📎 Related Notes

- [[Builds/Drone Build/Drone Build]] — Full parts list by phase
- [[Builds/Drone Build/Drone Setup]] — VOXL / Modal software & firmware setup

---

## 📓 Session Notes

*Running log of work sessions — newest first.*

### 2026-05-23
- Restructured build into phases — manual flight first, autonomy second
- Parts list in [[Builds/Drone Build/Drone Build]] now organized by phase
- Added RC transmitter to Phase 1 — RadioMaster TX16S or Boxer (EdgeTX + ELRS)
- Phase 1 blockers: FC, battery, props, RC TX/RX selection
- FC recommendation: pick ArduCopter-compatible now (Pixhawk 6C or Matek H743) to avoid hardware swap later
- Battery recommendation: 6S Li-Ion for efficiency goal
