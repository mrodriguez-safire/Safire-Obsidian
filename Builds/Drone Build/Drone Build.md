---
tags:
  - drone
  - hardware
  - parts-list
created: 2026-05-23
updated: 2026-05-23
status: in-progress
type: parts-list
related:
  - "[[Builds/Drone Build/00 - Hub]]"
  - "[[Builds/Drone Build/Drone Setup]]"
---

# Drone Build — Parts List

> See also: [[Builds/Drone Build/00 - Hub]] for project overview, phases, and goals.
> See also: [[Builds/Drone Build/Drone Setup]] for software/firmware setup.

## Overview
Drones are classified by prop size. A 10" drone has four 10" props and is considered large — capable of heavy payloads and long flight times. Racing drones are typically 3–5". This build targets the large/efficiency end of the spectrum.

---

## Phase 1 — Minimal Manual Flight

*Everything needed to get off the ground under RC control with basic stabilization. No GPS, no autonomy, no comms stack yet.*

### Frame
- [Tarot 650 Carbon Fiber](https://www.amazon.com/Tarot-TL65B01-Aircraft-Quadcopter-Helicopter/dp/B00O0NGT8A/ref=sr_1_1)

### Motors
- [4x PRO 4215-380kv Brushless Motor 6-12s (for 13-15" props)](https://www.amazon.com/4215-380kv-Brushless-Motor-13-15Propeller-Multicopter/dp/B0FTG3GRTS/ref=sr_1_4)

### ESCs
- [HOBBYWING XRotor Pro 40A COB (2pcs)](https://www.amazon.com/Hobbywing-XRotor-Pro-40A-2pcs/dp/B0109B0Y0A/ref=sr_1_2)
- ⚠️ This is a 2-pack of dual ESCs (2-in-1). Verify pinout/wiring before ordering a second set.

### Props
- TBD — 13–15" to match motors. Carbon fiber preferred for efficiency.

### Flight Controller
- TBD
- ⚠️ Key decision: pick one that supports ArduCopter now so we don't swap it in Phase 2. Pixhawk 6C or Matek H743 are strong candidates.

### Battery
- TBD
- ⚠️ Core to the flight time goal. 6S Li-Ion (e.g. 6S 10,000–15,000mAh) strongly preferred over LiPo for energy density and cycle life. Heavier but worth it at this scale.

### Power Distribution
- TBD — PDB or solder directly to ESCs. Confirm current capacity covers all 4 ESCs at peak draw.

### RC Transmitter (Controller)
- TBD — RadioMaster TX16S or Boxer recommended. Both run EdgeTX (open source, highly configurable) with ELRS built in.
- TX16S: larger screen, more switches, more capable — good for full flight mode and tuning control.
- Boxer: more compact and portable with the same core capability.
- Given you're comfortable with configuration, either is a great fit. TX16S is the safer long-term pick.

### RC Receiver
- TBD — ExpressLRS (ELRS) recommended. Long range, open source, low latency. Must match TX protocol (ELRS TX → ELRS RX).

---

## Phase 2 — Autonomous Flight & Navigation

*Adds GPS-based position hold, autonomous takeoff/landing, and waypoint missions. Requires Phase 1 complete.*

### GPS / Compass Module
- TBD — M9N or M10 GPS recommended. Dual compass preferred. Mount away from motor interference.

### Onboard Computer
- TBD — Needed for advanced autonomy beyond what the FC handles natively.
- Candidates: Raspberry Pi 5, Orange Pi 5, NVIDIA Jetson Orin Nano. Communicate with FC over MAVLink (UART or USB).
- ⚠️ Power draw and weight budget must be confirmed before selection.

### Telemetry Radio (Ground Link)
- TBD — SiK radio (915MHz) or RFD900 for ground station MAVLink link during autonomous ops.

---

## Phase 3 — Multi-Link Communications

*Full-duplex comms stack layered on top of autonomous platform.*

### 4G LTE Module
- TBD — Sierra Wireless / Quectel EC25 or similar. Pair with a MAVLink-over-LTE bridge (e.g. ZeroTier or custom).

### LoRa Module
- TBD — RFM95W or similar. Long-range low-bandwidth telemetry fallback.

### WiFi
- TBD — Onboard computer will handle WiFi natively if using RPi/Orange Pi.

---

## Phase 4 — HD Video

*Live HD video downlink to ground station.*

### Camera
- TBD — Evaluate: USB camera to onboard computer, or dedicated encoder board.

### Video Encoder / Streamer
- TBD — GStreamer pipeline on onboard computer is the likely path. VOXL streamer approach also explored (see [[Builds/Drone Build/Drone Setup]]).

---

## Related
- [[Planning/Safire Q4 Planning]]
- [[Builds/Mobile Power System]]
