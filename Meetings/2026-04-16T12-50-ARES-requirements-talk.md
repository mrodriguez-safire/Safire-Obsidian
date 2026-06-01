---
type: meeting
date: 2026-04-16
meeting_title: ARES case and pack requirements alignment
source_recording: ARES requirements talk.m4a
transcription_model: ggml-large-v3-turbo.bin
language: en
participants:
  - Danny
  - Liz
  - Justin
  - Mario
tags:
  - ares
  - requirements
  - power-electronics
  - case-design
  - battery-pack
  - bms
  - thermal
topics:
  - Case I/O (AC, USB-PD, Net Warrior, DC, NATO) vs requirements vs COTS
  - Internal power electronics, 48 V bus, derating, and custom distribution logic
  - Operating temperature targets vs customer zones and Yeti benchmark
  - HMI, pack–case interface, hot swap, and CAN
  - Prototype timeline estimates and contract/deliverable context
cursor_prompt_version: meeting_note:v1
transcript_path: "[[Tooling/transcripts/2026-04-16T12-50-ARES-requirements-talk.txt]]"
---

## Summary

The group walked through **ARES portable power case** subsystems (external/internal I/O, power path, HMI, pack interface) to align on **requirements versus vendor selection**—emphasizing that the goal is locking requirements and high-level system design first, not shopping COTS yet. They discussed **NEMA outlets, three USB-PD ports on a shared 240 W circuit, Net Warrior ports, generic/wide AC input for global charging, a generic DC input (possibly Anderson-style) for vehicle/NATO-style use via dongles**, and **descoping an internal MPPT** in favor of a generic DC path that can support external MPPT/NATO scenarios. **Internal vs external** USB-C and Net Warrior placement was debated; they settled on trying **a mix**: ports on both outside and inside (e.g. one of each class outside, more inside) for flexibility and feedback, pending mechanical/packaging reality.

**Power architecture**: 48 V DC bus from packs, bi-directional AC/DC inverter as a goal, SMPS for low-voltage logic, custom **power distribution / regulation** (USB-PD control, enable logic, possible throttling when AC and PD compete). **Pack BMS** expected to handle much charge/discharge orchestration over **CAN**; **no blind-mate** pack connector—signal + power harness (shielding/separate cables if needed for EMI). **Hot swap** was defined as needing **at least one pack with energy** installed; pulling both packs is out of scope for hold-up time. **Cold operation**: internal “−60 °C” marketing was not customer-sourced; Shaw’s zones cited **down to about −30 °C**; historical Alaska base data and MIL-STD-810H discussed; team converged on a **design goal around −40 °C** with **heating** (charge limits at very low temps noted). **HMI**: keep switches, e-ink, LEDs; **touchscreen inside** unpopular in cold/gloves—favor **scroll wheel / trackball-style** navigation; charging mode UI on interactive display. **Weight**: avoid a hard case-only target; compare to v1 heaviness complaints and Yeti reference; **two-person carry** mil human-factors limit to be looked up.

Pack topics were lighter (much already descoped together); **charging pack via USB-PD** was flagged as **TBD / cost**. Closing: **near-term focus** on BMS capability/CAN, USB-PD COTS for case and pack, compliance note on **non-China sourcing** for production BMS (warehouse unit OK for internal test). **Prototype timeline** rough guesses (e.g. ~3.5–4 months) were **not committed**—team wanted breakdown before quoting; **POP/contract dates** and revised contract with Brent mentioned as context.

## Decisions

- **Port layout (trial)**: Proceed with **both external and internal** USB-C / Net Warrior exposure (e.g. one of each “class” outside, additional ports inside—exact split described as “give it a whirl” for user feedback).
- **MPPT inside case**: Treated as **descoped**; **generic DC input** is the path to cover **NATO-style vehicle charging** and **external MPPT** use cases without a dedicated in-box MPPT controller.
- **Pack–case connector**: **Not blind-mate**—agreed blind-mate is unnecessarily difficult for this program.
- **Hot swap**: **At least one battery with remaining energy** must stay installed for uninterrupted operation; **no requirement** for internal hold-up if **both** packs are removed.
- **Cold-temperature design goal**: Align on **approximately −40 °C** as a **goal** with **heater** (and intent to outperform Yeti’s cold performance); exact certification vs “goal” language left as engineering/messaging balance.
- **Pack–case data**: **CAN** favored for noisy environment; pack-internal orchestration by the pack controller (not separate pack-to-pack CAN as described).

## Action items

- **Justin**: Present **case requirements** overview to **standup / broader group** (Friday in transcript).
- **Mario**: Deep dive **BMS** (CAN features, current limiting / soft connect to bus, pre-charge); consider **warehouse BMS** docs; evaluate **Tennessee** (non-China) BMS lead vs China unit for internal-only use.
- **Justin** (and team per discussion): **USB-PD** research—bi-directional port behavior, COTS applicable to **case and pack**.
- **Danny**: Consolidate discussion into **requirements / states** documentation; **connector** research.
- **Team**: Map **timeline** in phases before committing externally; coordinate with **Brent** on **revised contract** and customer expectations (**timeline TBD** until broken down).

## Open questions

- **NEMA 5-20** (or chosen AC connector) **voltage rating** vs **global AC** (120/240 V, 50/60 Hz) requirement—leave connector spec generic until confirmed.
- **USB-PD ports**: Whether **all** can be **bi-directional** in firmware/chip choice vs fixed sink/source roles—**more research** noted.
- **DC-in path**: Exact COTS vs custom **DC–DC charger** (MPPT-like or similar) to feed the system—form factor TBD but must not be forgotten.
- **Bi-directional inverter**: Whether a single unit can accept **wide-range AC** or whether **separate AC charger** path is needed if “dream” inverter is unavailable.
- **Pack charging via USB-PD**: **Feasibility and cost**—**pinned** for later; may be case port or accessory.
- **Mil human-factors**: **Numeric two-person carry** limit to cite as a weight requirement.

## Risks

- **Power budgeting**: Multiple high-power loads (e.g. full **240 W PD** plus **AC inverter** demand) may require **derating logic** and coordinated control if pack continuous output and thermal limits are tight.
- **Hot swap / bus merge**: **Voltage delta** between packs and **inrush/pre-charge**—depends heavily on **BMS CAN capabilities**; **solid-state** or BMS-controlled ramp called out as active investigation area.
- **Schedule vs contract**: Original contract scope (cells, certification, trailer, etc.) vs realistic **prototype**—**expectation management** with customer and **revised contract** still in flight; premature **timeline promises** were explicitly avoided.
- **Compliance sourcing**: **BMS** must not be China-origin for production; limits COTS options and schedule if alternatives are immature.
