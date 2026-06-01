---
title: Safire Product Paths & Verticals
created: 2026-04-06
updated: 2026-04-06
tags:
  - product
  - strategy
  - roadmap
  - verticals
  - safire
  - internal
source: Slack channel analysis (all channels)
author: Claude (AI-generated from Slack)
status: living-document
---

# Safire — Product Paths & Verticals

> **Note:** This document was synthesized entirely from Slack messages across all accessible channels as of April 6, 2026. It is intended as a working map of product directions — not an official roadmap. Some branches are aspirational or early-stage. Update as priorities shift.

---

## 🧭 Core Product Stack — "Tempest"

The **Tempest Stack** is Safire's primary integrated product offering, referenced across BD and PD channels as the unified demo and commercial package. It consists of three components:

| Product | Role |
|---|---|
| **EOS** (Energy Operating System) | Software intelligence layer — data visualization, AI/ML, dashboarding |
| **BOLT** | Hardware IoT node — attaches to batteries, transmits telemetry via mesh |
| **STORM** | Edge computing hub / ground station that receives BOLT data |

All three are sold/demoed together as a stack for battery intelligence and situational awareness.

---

## 🔋 Vertical 1 — Advanced Battery Hardware (Government Contracts)

*Oldest vertical. Directly tied to Air Force contracts. Hardware-first.*

### 1.1 ARES (Advanced Resilient Energy Systems)
- **Contract:** Air Force OTA — FA94512590001
- **Deliverables:** Battery cell development + prototypes (BB2590, STUB, 6T) + LRIP units (SLTV, BAG)
- **End User:** 3rd ASOS (Air Force Special Operations), TACP community
- **Status:** Active — contract modifications in progress; Case V2 and ARES PACK are next deliverables
- **Branch:** Satcom suitcase battery (carry-on style with built-in energy storage + power distribution) — emerged from JBER demo feedback
- **Branch:** Cold-weather battery performance — heating element integration with Picogrid Helios

### 1.2 LARES (Launch and Reentry Energy Survivability)
- **Contract:** Air Force D2P2 — FA864925P0308
- **Mission:** Prove high-density military batteries can survive Rocket Cargo delivery (launch/reentry)
- **Partner:** AFRL / DAF Rocket Cargo Vanguard Program
- **Branch:** Potential LARES Phase II partnership with UTSI / Space Information Labs
- **Branch:** Possible sub on $25M NEST battery proposal (DOE)

### 1.3 C2ARC (Command & Control Asset Resilience Capability)
- **Contract:** Air Force TACFI — FA94512590004
- **Scope:** Integration suite combining Picogrid Helios + BD Robot Dog + Anduril/Gambit/Palantir
- **Vision (John Lee):** Full C2 Suite — Palantir next-gen C2 software + Anduril Ghost + Gambit AI robotic behaviors + Safire integration layer (~$2M total value)
- **Status:** Helios delivered; smart battery integration ("stinky stink") is Safire's IP opportunity
- **Branch:** SMART Battery Army SBIR Phase II (submitted Oct 2025)
- **Branch:** DIBC proposal (in consideration basket)

### 1.4 Nano / STE (Shear Thickening Electrolyte)
- **Channel:** #pd-nano (renamed from #pd-ste)
- **Concept:** Novel battery electrolyte using shear-thickening fluid (STF) + nanoparticles — impact-resistant, safer cells
- **Status:** Active R&D — rheology testing, DOE experiments, partner work with Glatfelter (separator), ORNL
- **Branch:** Potential integration with Sepion separator technology
- **Branch:** Evolectric discussion (impact-resistant cell design with electrodes between separator layers)

---

## 💻 Vertical 2 — EOS Software Platform

*The software layer that sits on top of any battery/energy asset. Multi-vertical by design.*

### 2.1 EOS — Data Center
- **Product:** Web + mobile app (PWA, not yet in App Store) — real-time 3D visualization of data center energy assets
- **Live:** `eos-data-center.vercel.app`
- **AI Models built (Corey):**
  - Hotspot Prediction — predicts DC hotspots before they happen
  - (Drone models also built but DC-specific one in progress)
- **Key insight (Jasmine):** EOS functions as a *library of solutions* — same platform, vertically adapted UX
- **Branch:** Grid exchange / energy arbitrage — batteries sold back to grid during low-demand windows (Tesla Autobidder model studied as reference)
- **Branch:** PUE dashboards — EU-style power usage effectiveness reporting, anticipated US regulatory mandate
- **Branch:** Water metering integration (mayimflow.com referenced as comp)
- **Branch:** City/municipal use — a city expressed interest in using EOS for a local jail facility
- **Branch:** Hyperscaler optimization (James Lavin meeting — modular battery + energy intel for large cloud operators)

### 2.2 EOS — Military / Drone / Field Use
- **ATAK overlay** — EOS data displayed within ATAK (geospatial C2 system used by DoD and some law enforcement)
- **AI Models (Corey):**
  - Platform Classifier — identifies asset type (drone, charger, etc.) from telemetry without being told
  - Endurance Prediction — predicts time-to-empty under current operating mode
- **Mission Readiness View (Jasmine concept):** GO/NO-GO dashboard per entity before a mission; exportable document for field use
- **Branch:** FOB (Forward Operating Base) deployment — BOLT + STORM for pre-mission battery truth data; lower-EMI environment before "denied" environments
- **Branch:** SOF / battlefield energy management — SOF teams flagged need for better battlefield energy management; Ukraine pathway discussed as proof point; Anduril Lattice integration target

### 2.3 EOS — Maritime
- **Prospect:** Maritime Robotics Systems (MRS), San Diego
- **Use Case:** Battery health tracking across multi-OEM fleets, mesh situational awareness in contested connectivity
- **Status:** Demo done, strong interest, site visit to scope Tempest integration on demo boats
- **Branch:** Autonomous maritime vessel fleet management

### 2.4 EOS — Security / Drone Fleet (Commercial)
- **Prospect:** Nightingale Security (Jack Wu) — large-scale autonomous drone security fleet
- **Status:** Pilot agreed, Tempest stack on test drones in Newark, CA
- **Prospect:** SMPRobotics — autonomous robot security; Bay Area; founder engaged, pilot interest
- **Prospect:** Flying Lion Inc. — DFR (Drone First Responder) training facility; multiple drone platforms; Tempest seen as highly applicable
- **Branch:** Multi-OEM battery unification layer (key differentiator called out by Nightingale and MRS)

### 2.5 EOS — Data Pipeline & AI Stack
- **Internal infrastructure** underpinning all EOS verticals
- **Public datasets being integrated:** ISO (CAISO), NOAA, datacenter locations, battery archives (batteryarchive.org, BDF), diesel/natural gas pricing (NYMEX, EIA, FRED)
- **Branch:** Snowflake Data Marketplace as data distribution channel (link shared Apr 6)
- **Branch:** Landgate energy markets integration (battery storage siting data)
- **Branch:** Energy arbitrage / autobidder — enable customers to bid stored energy back into grid markets (CA ISO EDAM, NYMEX futures)

---

## 📡 Vertical 3 — BOLT Hardware (IoT Mesh Node)

*Spun out of EOS hardware needs. Has its own product roadmap.*

### Product Configurations (Justin Mayer spec):
- **BOLT Mobile Smart** — attaches to mobile battery assets (drones, vehicles)
- **BOLT Industrial** — DC power version for data center rack components

### Roadmap branches:
- LoRa / LoRaWAN mesh networking — frequency-hopping (anti-jam) variants explored
- GPS + IMU + ambient temp + barometer sensor additions
- Coin cell backup battery — "dead battery AirTag" concept (transmit location even when primary battery dies)
- Encryption / anti-jamming for denied environments
- Waterproof + shock/vibration hardening
- **BOLT Level 5 concept** — variant large enough to run Stratos (local AI model) onboard a drone

---

## 🤖 Vertical 4 — STORM (Edge Hub)

*Ground station / edge compute counterpart to BOLT.*

### Roadmap branches:
- Convert to Raspberry Pi
- Explore alternative communication protocols
- Environmental hardening
- Integration with FreeIPA for shared PAM account management

---

## 🧠 Vertical 5 — Stratos (Edge AI / On-Device AI)

- **Concept:** Run a local AI model directly on a drone or field device — "EOS AI on the edge"
- **Referenced in:** #pd-bolt, #pd-software (as "Safire Stratos")
- **Key driver:** Justin Holbrook noted a drone company (Nightingale) wanting to load EOS AI directly onto their drone hardware
- **Branch:** BOLT Level 5 hardware variant to support Stratos compute requirements
- **Branch:** On-device inference for denied/contested environments where cloud connectivity is unavailable

---

## 💬 Vertical 6 — Safire Clear (Secure Messaging / Comms)

- **Product:** Secure chat application — currently a mobile PWA + web app; targeting TestFlight for iOS distribution
- **Key demo target:** White House IT (Director "RJ") — meeting rescheduled to April 9, 2026
- **Channel:** #pd-clear
- **Brainstormed AI features (John Lee):**
  - Conversation summaries
  - Chat → incident/maintenance report conversion
  - Ask AI about past conversations (natural language search)
  - AI task detection from messages
  - Shift handoff summaries
  - Smart reply suggestions
  - Operations dashboard aggregated from chat activity
- **Branch:** Web app version for users without phones (facility workers across buildings)
- **Branch:** AI-enhanced webapp — proactive suggestions, conversation intelligence
- **Branch:** Integration with EOS (referenced: "Safire Clear integrated with EOS by midnight Thursday")
- **Note:** ATAK and NettWarrior are the DoD comms systems Clear would need to interoperate with or differentiate from

---

## 🖨️ Vertical 7 — Kalaquo (AI-Assisted Hardware Design / 3D Printing)

- **Concept:** "From something you imagine in your mind to something you hold in your hand" — AI-assisted product design and fabrication tool
- **Channels:** #pd-software-kalaquo (archived/older), referenced in #pd-software and DMs
- **Products:**
  - **Kalaquo Lite** (`lite.app.kalaquo.com`) — lighter version
  - **Kalaquo Full** (`app.kalaquo.com`) — full web app
  - **Kalaquo Kids** — separate project, deployed as distinct branch
- **Also called:** "vibe CAD" / "vibe design" (Mario Rodriguez)
- **3D printer exploration:** Prusa Mini and Entina Tina2S evaluated for Kalaquo integration
- **Branch:** Kalaquo as internal tool for Safire hardware iteration (rapid prototyping of BOLT, STORM, battery enclosures)

---

## 🤝 Partner & Integration Paths (Cross-Vertical)

These are external integrations or partnerships that cut across multiple verticals:

| Partner | Relevance |
|---|---|
| **Picogrid / Helios** | C2ARC hardware; potential smart battery integration |
| **Anduril (Ghost + Lattice)** | C2 suite integration; SOF/battlefield |
| **Palantir** | C2 software layer for C2ARC suite |
| **Gambit AI** | Robotic behaviors layer for C2ARC |
| **R3 Experiential** | White-label Tempest bundling over R3 hardware; SBIR Phase III manufacturing |
| **Glatfelter** | Separator partner for STE/Nano research |
| **UTSI / Space Information Labs** | LARES Phase II, NEST proposal |
| **University of Nevada Reno** | Wide-area flight testing for Tempest stack validation |
| **Michigan National Guard** | Tempest stack pilot (government) |
| **COANG (Colorado Air National Guard)** | Helios deployment / C2ARC |
| **University of Illinois Chicago** | DOE sub-award proposal |

---

## 🗂️ Paths That Don't Clearly Fit Existing Verticals

These ideas emerged in Slack but don't map cleanly to the verticals above — worth tracking separately:

- **"Wolverine" (White House)** — Clear demo for White House IT; unclear if this becomes a standalone gov vertical or just a Clear sale
- **City/Municipal EOS** — jail use case; broader smart-city potential; not yet a formal vertical
- **Energy Arbitrage Platform** — autobidder concept for grid-connected battery operators; could be its own SaaS product separate from EOS DCIM
- **NEST ($25M DOE Battery Proposal)** — large-scale government battery program; potential partner play
- **SMART Battery Army SBIR Phase II** — new cell chemistry / intelligence for Army; overlaps with ARES but separate contract vehicle
- **DIBC Proposal** — in government consideration basket; details not fully surfaced
- **Loombotic partnership** (manufacturing) — flagged by Reindustrialize contact; future manufacturing scale path

---

## 📌 Key Observations

1. **EOS is the connective tissue** — it appears in every vertical as the software intelligence layer. The architecture decision (one platform, vertical-specific UX) is the right call but adds complexity.
2. **Tempest Stack is the commercial wedge** — nearly every BD meeting demo'ed Bolt + Storm + EOS together.
3. **Clear and Kalaquo are parallel bets** — both have dedicated dev effort but less obvious integration into the core energy/battery thesis.
4. **Stratos is early but strategic** — on-device AI for denied environments is a defensible moat if it ships.
5. **Battery hardware (ARES/LARES/C2ARC) funds the software** — government contracts are the financial backbone while commercial software scales.
6. **STE/Nano is a long-term R&D bet** — potential to differentiate the actual cell chemistry, not just the software layer on top.
