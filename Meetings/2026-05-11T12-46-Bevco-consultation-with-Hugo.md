---
type: meeting
date: 2026-05-11
meeting_title: Bevco consultation with Hugo — battery test setup, BMS, and timeline
source_recording: Bevco consultation with Hugo.m4a
transcription_model: ggml-large-v3-turbo.bin
language: en
participants:
  - Hugo
  - Safire team (unidentified speakers)
tags:
  - battery
  - testing
  - bms
  - dcir
  - capacity-test
  - drive-cycle
  - thermal-chamber
  - orion-bms
  - consulting
  - hugo
topics:
  - Standard battery characterization tests (DCIR, capacity, drive cycle)
  - BMS behavior, balancing, and data collection
  - Custom 60V / 1.5 kWh pack and Spectra-built pack testing
  - Lab equipment inventory and cycler setup
  - Timeline, training, and remote vs on-site work
  - ITAR / data-sharing constraints with a non-US-citizen consultant
cursor_prompt_version: meeting_note:v1
transcript_path: "[[Tooling/transcripts/2026-05-11T12-46-Bevco-consultation-with-Hugo.txt]]"
---

## Summary

Hugo (a battery testing consultant; full-time QA/QC inspector for utility-scale solar/battery projects, LA-based, originally from the Champagne region of France, permanent resident — not a US citizen) walked the Safire team through the basic in-house battery characterization tests they should be running and reviewed available lab equipment. The conversation covered three core tests, BMS considerations, two specific battery projects (a custom ~60 V, 1.5 kWh pack — with plans to pair two for ~3 kWh — and an existing Spectra-built pack with a special wide-temperature electrolyte), available cyclers and a thermal chamber, and a rough setup timeline. Safety/certification testing (nail penetration, thermal runaway, etc.) will be sent to outside testing houses and is explicitly out of scope for in-house work. Hugo will also send over emails from equipment vendors and discuss budget and contract terms with Bill separately.

## Key technical content

- **DCIR test (example flow for a repurposed pack):**
  1. Full charge / full discharge to measure capacity (~couple of hours each).
  2. Discharge from 100% → 80% SOC, then apply a negative pulse and a positive pulse, ~10 s at 1C.
  3. Discharge to 20% SOC and repeat the same pulses.
  4. More granular variant: repeat every 10% SOC to plot DCIR (positive/negative) vs SOC.
- **Capacity test:** the full charge/discharge characterization above.
- **Drive cycle:** mimic operating conditions using a programmable dynamic load with a defined work profile. Hugo has previously done accelerated aging by running building-load on/off cycles, topping off, and re-running drive cycles repeatedly; the number of completable drive cycles drops as the battery degrades. Long-term aging testing (months) is **out of scope for now** — the team agreed they don't have that kind of time. Design-of-experiments approaches (varying temperature, drive cycle stringency, pause times) can compress ~1 year of aging into ~1 month if desired later.
- **BMS considerations:** older BMSes show more pack imbalance, which can limit pack operation. Active BMSes (charging one battery from another) are typically too expensive; most products are passive, with some semi-hybrid designs that use a capacitor for balancing. Worth tracking total balancing spread and intra-pack thermal spread as data.

## Battery projects discussed

- **Custom ~60 V pack (in development):** target 1.5 kWh per pack, plan for two packs in a system → ~3 kWh total. Power target: ~1700 W continuous, ~2000 W peak. Max voltage observed ~59 V (Hugo flagged that "59" in the data may correspond to charged state — needs confirmation against C-rate/spec). Will use an off-the-shelf **Orion BMS** (chosen specifically because it is US-made, which matters for government contracts), communicating over CAN. Safire will have full control over contactors on this pack.
- **Spectra-built pack (already on hand):** designed to operate over a wider cold/hot temperature range thanks to a special electrolyte. Plan: test first at room temperature, then in the thermal chamber across the range. BMS interface and contactor control on this pack are not yet well understood — Hugo will investigate the BMS in parallel with cycler bring-up.

## Equipment review

- Two larger NHR-style cyclers and a thermal/cycle chamber are present.
- One small benchtop unit was discussed at length: it appears to be a **DC load only** (not a power supply), with a voltage range that may not cover the ~50–60 V pack range — spec sheet showed 0–120 V (units 3491/12 mentioned), so it should be in range, but since it can't source current it was effectively scratched as a primary cycler candidate.
- A separate small cycler running off standard 115 V was mentioned as ideal for light-duty, in-place cycling so the team doesn't have to drive packs back and forth — Hugo would like to see it set up here.
- A shock thermal chamber (with tubes on the back) is also on site but not currently used.
- Smaller benchtop loads/supplies will be used for manual checks but not the main automated testing.

## Decisions

- **In-house testing scope:** DCIR, capacity, and drive-cycle tests only. Safety and certification testing (nail penetration, thermal runaway, etc.) will be outsourced to certified test houses.
- **Long-term aging tests** (months-long) are dropped for now due to schedule.
- **Orion BMS** confirmed for the custom 60 V pack, with CAN communication, primarily because it is US-made (relevant to government contracts).
- The DC-load-only benchtop unit will not be used as a primary cycler.
- Hugo will send a summary email after the meeting; commercial/contract terms will be handled with Bill.

## Action items

- **Hugo:** send a summary email of the meeting and the vendor emails he has received; investigate the Spectra pack's BMS to determine its capabilities (idle data read, charge response, contactor control); offer a pair-programming session on data analysis once data starts flowing.
- **Safire team:** send Hugo the spreadsheet with pack specs (capacity, voltage, C-rate); sort out the contract / NDA / ITAR posture with Bill before kickoff; clarify which data can leave the lab vs. must stay on a local on-site machine; set up a Slack external channel for Hugo.
- **Both:** in parallel — bring up the main cycler(s) (longest pole, ~2 weeks if everything works) while Hugo characterizes the BMS; once the cycler is up, ~1 week to write/debug a test program and ~1 day to run a full cycle.
- **Stretch goal:** have the first battery tested ~1 month out (cycler set up + first test cycle), acknowledging Hugo has business travel the first and third weeks of June.

## Open questions

- Exact C-rate the 1700 W continuous / 2000 W peak target corresponds to for the custom pack — Hugo wants this from the spec spreadsheet to judge thermal behavior (1C vs 5–10C territory).
- Whether the small DC-only benchtop load actually covers the ~50–60 V range in practice (spec sheet suggests yes, but to be verified before relying on it).
- Capabilities and openness of the Spectra pack's BMS (can contactors be closed externally? can pack voltage be read directly?).
- Final data-handling policy: which manuals, scripts, specs, and test data Hugo can hold on his personal/remote machine vs. only on a dedicated on-site computer; whether an NDA enables broader sharing.
- ITAR applicability to test-equipment setup work — the team's expectation is that equipment bring-up is independent of ITAR-covered contract content, but this needs explicit confirmation with Bill (Hugo is a French permanent resident, not a US citizen, and works for a Sacramento office of a China-based company founded by a French CEO).

## Risks

- **Schedule risk** on the cycler bring-up — Hugo's "2 weeks if everything works" caveat plus two June business trips (week 1 and week 3) could push the first full test out.
- **BMS unknowns** on the Spectra pack could become a blocker if the BMS interface doesn't expose what's needed to safely cycle and log the pack.
- **Electrical connection / interconnect work** to the cyclers was repeatedly flagged as a likely blocker; the team is trying to get it done early.
- **Data sensitivity / ITAR** could constrain remote work and require all battery-specific testing to happen on a dedicated on-site machine, reducing Hugo's flexibility.
- **Fire suppression** in both buildings was noted as "lackluster" — relevant given battery testing on site.

## Notes on attribution

Speaker labels in the raw transcript are not separated, so individual Safire-side attendees were not reliably identifiable. Hugo is the only named external participant; the rest are recorded here generically as "Safire team."

---

## Related — NHR lab setup (2026-06-25)

- [[Projects/NHR Battery Test Setup/00 - Hub|NHR Battery Test Setup — Hub]]
- [[Projects/NHR Battery Test Setup/NHR Setup Guide]]
- [[Projects/NHR Battery Test Setup/First-Time Setup Checklist]] — DCIR/capacity/drive cycle after cycler bring-up
- [[Projects/NHR Battery Test Setup/Open Items]] — cycler schedule, Spectra BMS unknowns
- [[Projects/NHR Battery Test Setup/480V Power and Electrical]] — facility power for NHR cyclers
