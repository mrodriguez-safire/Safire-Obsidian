# Ares Descoping — Summary

**Sources:** [[Ares descoping meeting pt 1.txt]], [[Ares descoping meeting pt 2.txt]]  
**Context:** Internal working session on **Aries** (portable case + removable **Aries battery packs**) aligned to **3rd ASOS** / Air Force engagement; descoping and requirements clarification ahead of execution.

---

## Customer & program backdrop

- **3rd ASOS** (Aircraft Support); primary contact described as **Captain Shaw** as technical POC / aggregator for multiple stakeholders.
- Historical thread: Safire **shear-thickening electrolyte** explored for ballistic / vehicle applications (e.g. **SLTV**); ion mobility limits pushed those toward **low-voltage auxiliary** roles rather than main traction packs.
- **Contract / deliverables (as discussed):** emphasis on an **Aries case** (successor to **Aries case V1** — Pelican-class, USB-C, **NEMA 5-20**, ingress protection, HMI) paired with **removable Aries packs** (V2-style prototype). Quantity discussion: at least **one case**, **four packs** so two can run in-case while two are spares for swap (case has **two slots**).
- **Cold / Arctic scenario:** insulation and **heating** contemplated for **both case and pack** (not only pack).

---

## Technical direction (agreed or heavily debated)

| Topic | Outcome / direction |
| --- | --- |
| **Energy & power** | ~**1.5 kWh** target per pack (cell-dependent up to ~1.91 kWh mentioned); case inverter power on order of **2–3 kW** (V1-class Bigatron/Victron-style capability referenced). |
| **User-configurable series stacking** | **Not a stated customer requirement**; treating as R&D — **descoping** removes significant custom BMS / electronics load vs. **buy/configure COTS CAN BMS** (DigiKey-type modules, carrier boards, pre-charge, shunts). |
| **Parallel / hot swap** | Expect **hot-swappable packs** with pragmatic definition: **brief output blip acceptable** while swapping one pack; **both packs out** means load drops. Avoid assuming **true UPS-grade** ride-through unless specified. |
| **Pack ↔ case comms** | **Interface required**; **pack → case** for SOC/state is more efficient; **case as aggregator / master** for multiple BMSs still needs clear architecture (producer/consumer, addressing). |
| **Position / CAN identity** | **Hardware identification** needed (slot/address), whether via **connector pin encoding**, **north/south** bus history from prior architecture, etc. — still required even for “two parallel packs,” not only for large series stacks. |
| **Ports (case & pack)** | **USB-C PD 3.1** (240 W class), **Net Warrior / ATAK** usage, **NEMA 5-20** AC; **two high-power USB-C ports** called out as a reasonable baseline (power-split behavior TBD). Pack port count partly **TBD** with customer. |
| **Display / UX** | **E-paper** was marketed but not strictly required; **LCD** as compromise; **segment LEDs** weak for diagnostics. **Blackout / “night launch”** mode (no light leakage) matters — e-paper fits low-light; internal **viewing light** debated vs. flashlight use. |
| **Physical / UX feedback** | Preference for **hard switches** over easy-to-bump virtual controls (aligned with field feedback on accidental shutoffs). Skepticism that some **AI-summarized requirement language** in internal docs matches source eval language — **verify against originals**. |
| **Charging sources** | Multi-source charging: **shore AC** (wide input range / global voltages on charger side), **12 V / 24 V vehicle**, **~28 V military vehicle bus** — likely **adapter/cable kit** rather than one built-in “cigarette lighter” solution. |
| **Form factor** | Pack sizing tied to **radio pouch** constraints (e.g. **PRC-117G**-class envelope ~**14.25" × 10.5" × 3.5"** with some slack). **Weight target** ~**≤ 25 lb** per pack called out (vs. higher mil human-factors limits). |
| **Mobility** | **Wheels** are important; baseline comparison to **Goal Zero Yeti 3000**-class gear (not IP-rated); need field-credible packaging. **Commercial carry-on** requirement questioned — likely **not** a real program constraint for this configuration. |

---

## Process, tooling, and next steps

- **Requirements:** Move from slide-only alignment to a **structured requirements artifact** (spreadsheet/DB-style: ID, text, source, **COTS vs custom**, priority, testability, verification). Apply same pattern to **case** and **pack**.
- **Liz’s descoping / CDR notes:** useful as a starting pass; team should **strike bogus items** (e.g. carry-on) and **reconcile hot-swap language** with the agreed field definition.
- **Linear:** use **Linear** under existing **Project Aries** (case + pack together for now; can split later). Break work into **inventory of interfaces**, **buy-vs-build** decisions, firmware/CAN tasks, etc.
- **Simulation / “digital twin”:** interest in **interactive scenario visualization** (non-EM spice-level) for stakeholders — separate from full physics simulation; possible tie-in to existing CAD / visualization toolchain.
- **Timeline / contract:** concern that **schedule vs. contract line items / PoP** is tight; **removing series-stack custom work** helps but may not be sufficient alone — need explicit **PoP** review and possible **modification** discussion if needed.

---

## Open items / follow-ups

- Finalize **physical connector plan** (high-power pack–case interface, blind-mate vs discrete power+signal, standard connectors).
- Confirm **hot swap** language with customer in writing (blip tolerance, minimum packs installed).
- **Nail discharge / load profiles** — users often cannot state peak W; may need **inventory of intended equipment** or representative loads.
- **USB-C port count and per-port power budget** — confirm with Shaw / users (240 W continuous vs. split ports, cable/PD negotiation realities).
- **Buy vs build** electronics: pick candidate **COTS BMS**, validate **current / pre-charge / FET** needs, envelope in CAD.
- **EMC / EMI** language placeholders — replace with testable government-appropriate criteria when defined.
