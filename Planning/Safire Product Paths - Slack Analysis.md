---
title: Safire Product Paths – Slack Analysis
date: 2026-04-06
author: Claude (AI Analysis)
tags:
  - safire
  - product
  - strategy
  - roadmap
  - verticals
  - tempest
  - eos
  - bolt
  - storm
  - clear
  - ares
  - lares
  - c2arc
  - nano
  - kalaquo
  - stratos
type: analysis
status: draft
source: slack-analysis
---

# Safire Product Paths – Slack Analysis
> Synthesized from Slack channels: #pd-general, #pd-eos, #pd-bolt, #pd-clear, #pd-nano, #pd-data-collection, #pd-energy-systems, #dp-ares-ota, #dp-lares, #dp-c2arc-tacfi, #bd-commercial, #bd-active-proposals, and others.
> **Date of analysis:** April 6, 2026

---

## 🧭 Overview

Safire's core identity is an **energy intelligence company** building hardware + software for battery-powered assets. The flagship product suite is called the **Tempest Stack**, which bundles three core products: **EOS**, **BOLT**, and **STORM**. From this foundation, a growing number of verticals, sub-products, and adjacent paths are branching out — some clearly inside the core vision, some emerging opportunistically.

---

## 🏗️ Core Product Suite: The Tempest Stack

### EOS — Energy Operating System
The central software platform. A 3D visualization and AI-powered dashboard for monitoring battery-powered assets, energy flows, and platform health in real time. Described internally as a "library of solutions" that adapts its UX by vertical (DoD, Data Centers, etc.).

**Core EOS sub-products / layers:**
- **EOS Base** – Shared repo and core architecture for all EOS verticals
- **EOS Data Center (eos-dc)** – UI for data center energy management. Live as a PWA (Progressive Web App), not yet in the App Store. Features include 3D rack visualization, hotspot prediction, cost-per-kWh tracking, battery arbitrage, and PUE dashboards
- **EOS DoD / Military** – Battlefield energy management, mission readiness GO/NO-GO, ATAK overlay integration, Bolt/Storm telemetry visualization
- **EOS Maritime** – Emerging. Brainstormed for Maritime Robotics Systems; battery health tracking and mesh situational awareness on maritime platforms (boats, USVs)
- **EOS Drone / Aerial** – AI models for platform classification, endurance prediction, pre-mission battery readiness certification
- **EOS Municipal/Fixed-Site** – Emerging. A city expressed interest in using EOS for a local jail. Water metering adjacent use cases also mentioned (Mayim Flow reference)

**EOS AI Stack (Stratos):**
- On-device / edge AI layer being developed separately as **Safire Stratos**
- Discussed as potentially loadable directly onto drones with sufficient onboard hardware
- Includes AI models: platform classifier, endurance predictor, anomaly detection, charge-time estimator, hotspot predictor

---

### BOLT — IoT Telemetry Hardware Node
A small hardware device that attaches to battery-powered assets and transmits real-time telemetry (voltage, current, GPS, temp, IMU) via mesh networking (LoRa/LoRaWAN).

**BOLT product configurations (defined):**
- BOLT Mobile Smart
- BOLT Industrial (DC power for data center rack components – under consideration)
- BOLT Level 1–4 (tiered capability levels)
- BOLT Level 5 (proposed) – Stratos-capable, runs local AI model onboard for drone applications

**BOLT next-gen development paths:**
- Adding coin cell backup battery (acts as AirTag for dead-battery assets)
- Anti-jamming via frequency-hopping LoRa chip (SX1280)
- GPS, IMU, ambient temp, barometric sensors
- Improved encryption and environmental hardening
- Mesh extender (solar-powered Meshtastic node)
- Maritime-specific use case (brainstorm in progress)

---

### STORM — Edge Gateway / Base Station
The ground-based hub/receiver for BOLT telemetry. Being converted to Raspberry Pi. Acts as the local intelligence layer and communications bridge.

**STORM development paths:**
- Pi conversion
- Multiple communication protocol support
- Waterproof + shock/vibration hardening
- Robot Dog integration (via C2ARC contract)

---

## 🔌 Government Contract Programs (Hardware Verticals)

### ARES – Advanced Resilient Energy Systems
**Contract:** Air Force OTA #FA94512590001  
**What it is:** Military-grade modular battery development. Products include:
- BB2590 (18650 prototype)
- STUB battery
- 6T battery format
- **ARES Case V1 & V2** – carry-on style enclosures for TACP/SOCOM field use
- **SLTV** (Small Lightweight Vehicle) – battery pack for electric tactical vehicle. Achieved 34+ miles/charge in cold weather testing
- **BAG** – another form factor for field deployment

**Branching paths within ARES:**
- Satcom "suitcase" with integrated energy storage and power distribution (requested by 3rd ASOS; analog to Starlink-in-a-box)
- Cold-weather battery performance improvements (partnership discussion with Carver Sci)
- Potential PRIME Trailer and TMS (Thermal Management System) integration
- ISU (Intermodal Steel Unit) power system

---

### LARES – Launch and Reentry Energy Survivability
**Contract:** Air Force D2P2 #FA864925P0308  
**What it is:** High-density military battery designed to survive the launch, reentry, and delivery conditions of the **DAF Rocket Cargo Vanguard Program** (SpaceX Starship / Blue Origin delivery of military supplies via rocket).

**Branching paths:**
- LARES Phase II (in planning)
- Potential partnership with Space Information Labs (UTSI/Peng) for NEST $25M battery proposal
- University of Illinois Chicago DOE sub-award (battery materials research)

---

### C2ARC – Command & Control Asset Resilience Capability
**Contract:** Air Force TACFI #FA94512590004  
**What it is:** A C2 suite integrating multiple vendor hardware, with Safire as the integrator/orchestrator.

**Current components:**
- **Picogrid Helios** – modular power system (Safire procuring & deploying 6 units)
- **BD Robot Dog** – autonomous ground platform with Bolt/Storm integration
- **Anduril Ghost** (autonomous air vehicle)
- **Gambit AI** (robotic behaviors / autonomy layer)
- **Palantir next-gen C2 software**

**Goal:** Build a sellable, full C2 Suite. Stated vision: integrate Palantir C2 + Anduril Ghost + Gambit AI + Picogrid Helios + Safire Tempest into a cohesive sold package (~$2M price point concept).

**Branching paths:**
- Smart battery integration into Helios (making the "dumb" Helios battery intelligent via Safire BMS)
- Cold-weather heating element integration for Helios packs
- Michigan National Guard pilot (Tempest stack testing)
- Colorado National Guard / COANG deployments

---

## 📡 Safire Clear
**What it is:** A secure, AI-enhanced messaging and team communication app. Described as a private, database-backed chat platform distinct from Google Chat or Slack. Currently being demoed as a web app + TestFlight (iOS) distribution in progress.

**Target customers:**
- **White House IT (Wolverine)** – Demo scheduled with Director of White House IT (April 9 meeting)
- **SOCOM / Special Operations Forces** – Battlefield comms use case
- **Schools / Public Sector** – Identified (LA school district uses Google Chat as comparable)
- **Facilities Management / Operations** – "Safire Clear for WH" use case: maintenance workers who don't always have phones

**AI feature paths being explored:**
- Conversation summaries
- Chat → Incident/Maintenance Report conversion
- Ask AI about past conversations (search memory)
- AI task detection from messages
- Shift handoff summaries
- Smart reply suggestions
- Operations dashboard generated from chat content

**Integration paths:**
- FirstNet / Verizon / ATT connectivity (government field comms)
- CAPE integration
- EOS integration (Clear integrated with EOS, mentioned as a sprint deliverable)

---

## 🧪 Nano / STE – Shear Thickening Electrolyte
**Channel:** #pd-nano (formerly #pd-ste)  
**What it is:** Deep materials R&D into a novel battery electrolyte that stiffens under impact (shear thickening fluid behavior), potentially making battery cells impact-resistant and safer.

**Research paths:**
- Fumed silica nanoparticle suspensions in liquid electrolyte (EC/DMC, EC/EMC)
- PEO polymer matrix experiments
- Functionalized silica surface chemistry (C4, C8 urea)
- Multiphasic STF-elastomer systems
- Partnering with Glatfelter on separators
- UCSD collaboration (PVDF-HFP/fumed SiO2/CNT separator paper)
- ORNL rheology testing
- Consideration of Sepion's separator technology
- Exploring Samsung and Evolectric as partners/customers

**Potential product path:** Proprietary impact-resistant battery cells sold into military, EV, and industrial markets. Could become the underlying cell technology inside ARES, LARES, and SLTV packs.

---

## 🖨️ Kalaquo — AI-Assisted 3D Design / Manufacturing Tool
**What it is:** A software tool described as "vibe CAD" — AI-assisted product design from concept to manufacturable output. Has a **Kalaquo Lite** (v1.0) and a **Full Version**. Also a product website at kalaquo.com. A **Kalaquo Kids** project was spun up separately.

**Status:** Demoed at Vertex. Appears to be a separate product line, not bundled into Tempest.

**Branching paths:**
- Kalaquo Lite (simplified/entry version)
- Kalaquo Kids (separate educational or simplified fork)
- Integration with 3D printing hardware (Prusa Mini, Tina2S explored)
- Potential open-source hardware pairing

---

## 🌐 EOS Data Collection Infrastructure
**Channel:** #pd-data-collection  
**What it is:** The internal data pipeline and ingestion layer that feeds EOS's AI models. Being built out as a streaming telemetry database (TimescaleDB, Netdata on Nvidia Spark).

**Data sources being connected:**
- BOLT/STORM live telemetry
- CA ISO grid data (CAISO API)
- NOAA weather datasets
- Battery archive data (BatteryArchive.org, BDF standard)
- Natural gas pricing (FRED, EIA, NYMEX Henry Hub)
- Diesel pricing (NYMEX ULSD)
- Data center locations dataset
- FreeIPA for shared access management across Spark nodes

**Potential product path:** Proprietary battery + energy training dataset and AI model suite that could be licensed or white-labeled.

---

## 💼 Commercial BD Paths (Emerging Verticals)

These are customer-driven paths surfaced through BD activity — some may become formal product verticals:

| Prospect / Partner | Vertical | Status |
|---|---|---|
| **Maritime Robotics Systems (MRS)** | Maritime – EOS for boats/USVs | Demo done; San Diego site visit completed; pilot scoping underway |
| **Nightingale Security** | Drone security fleets (DFR) | In-person demo done; strategic partnership agreement being drafted |
| **R3 Experiential** | White-label Tempest bundling + manufacturing | MNDA sent; follow-up SOWs in progress |
| **University of Nevada Reno (UNR)** | Wide-area drone flight testing / battery validation | Strong alignment; live test environment for Tempest |
| **SMPRobotics** | Ground robotics / security robots | Pilot interest expressed; founder relationship in place |
| **Bacardi / Beverage Warehouse** | Drone-based warehouse inventory + energy | BD opportunity identified |
| **City municipal customer** | Fixed-site – jail energy management | Interest expressed; Darren to discuss |
| **James Lavin (Data Center Executive)** | Hyperscaler optimization + government data centers | Introductory meeting done |
| **USASOC / SORD** | Special Operations – Tempest + ATAK overlay | Teams call scheduled; EOS feedback loop active |
| **Michigan National Guard** | Tempest stack pilot | Invited by contact |
| **Flying Lion (DFR Training)** | Drone first responder training facilities | Outreach planned |
| **Defense Innovation Unit** | Government procurement path | Meeting noted |

---

## 🔀 Paths That Don't Cleanly Fit Existing Verticals

These are ideas or threads that have emerged but don't map neatly into any current product vertical:

1. **Energy Grid Arbitrage / Autobidder** – Discussed referencing Tesla's Megapack Autobidder model. EOS could include automated grid bidding logic for data centers with excess battery capacity. Not yet a product.
2. **ATAK Overlay / CIP/COP Integration** – Integrating EOS into the open-source TAK ecosystem for defense. Active work via Vercel demo but not a standalone product yet.
3. **Kalaquo Kids** – Unclear scope; a separate fork of Kalaquo for an undisclosed purpose (educational? simplified UI?).
4. **AI Skills / Agent Layer** – Darren sharing research on AI "Skills" standards (agentskills.io). Suggests an agent-based product layer may be in conceptual development.
5. **WASM Mobile Asset Tracking** – Darren shared a link on WASM-based real-time flight tracking. Possible future EOS feature, not yet a product.
6. **Landgate / Geospatial Energy Markets** – Landgate.com referenced for grid battery placement and energy market data. Potential data partner or platform feature.
7. **BOM / Product Configuration Management** – Darren asked about existing software for this. Potential internal tooling need or future product gap.
8. **SMART Battery (Army SBIR Phase II)** – Submitted Oct 2025. A separately funded R&D path for an Army-specific smart battery. Could become a ARES-adjacent product family.
9. **DIBC Proposal** – Received "Met" rating; in the basket for potential government award. Not yet a formal product line.
10. **NEST $25M Battery Proposal** – A large DOE/military battery program Safire is pursuing as a partner (with UTSI/Space Information Labs). Could anchor a new energy storage product family.
11. **EU-Style PUE Dashboards** – US regulatory mandate expected soon. Safire's EOS DC could become a compliance tool. Not yet positioned as such.
12. **Safire Clear + EOS Integration** – Combining the comms platform (Clear) with the energy intelligence platform (EOS). If completed, could create a unified ops platform for facilities/military customers.

---

## 📋 Notes on Naming / Branding

- The overall hardware+software stack is branded **Tempest** (Bolt + Storm + EOS)
- The edge AI layer is called **Stratos** (Safire Stratos)
- The comms product is **Safire Clear**
- The 3D design tool is **Kalaquo** (with a Lite version)
- The electrolyte R&D is internally called **STE** or **Nano**
- The government battery hardware programs are named by contract: **ARES, LARES, C2ARC**

---

*Note: This analysis is based solely on Slack message history as of April 6, 2026. It does not include information from other internal systems (Notion, Google Drive, Asana, etc.).*
