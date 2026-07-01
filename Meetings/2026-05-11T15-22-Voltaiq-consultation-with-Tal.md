---
type: meeting
date: 2026-05-11
meeting_title: Voltaiq consultation with Tal — NHR/Maccor cycler setup and battery test scoping
source_recording: Voltaiq consultation with Tal.m4a
transcription_model: ggml-large-v3-turbo.bin
language: en
participants:
  - Tal
  - Safire team (unidentified speakers, including a lead firmware engineer)
tags:
  - battery
  - testing
  - dcir
  - capacity-test
  - drive-cycle
  - hppc
  - nhr-9200
  - maccor
  - espec
  - thermal-chamber
  - cell-binning
  - voltaiq
  - consulting
topics:
  - Planned characterization tests (DCIR, capacity, drive cycle, HPPC)
  - Cell- vs pack-level testing and modeling
  - Cell binning and supplier quality variability
  - Inventory of NHR 9200, Maccor cycler, and ESPEC chambers
  - NHR setup logistics (Windows 10 host, virtual machine files, NHR→NI history)
  - Setup timeline and scope of work Safire wants to offload
cursor_prompt_version: meeting_note:v1
transcript_path: "[[Tooling/transcripts/2026-05-11T15-22-Voltaiq-consultation-with-Tal.txt]]"
---

## Summary

Tal (battery testing consultant) toured Safire's lab and discussed how to stand up the battery test equipment and what tests to run on Safire's first SBIR-driven low-volume packs. Safire's lead firmware engineer explained that the team is overloaded with other firmware/software work and wants to offload as much of the cycler/thermal-chamber bring-up and initial test execution as possible — ideally arriving at a state where standardized DCIR, capacity, and drive-cycle tests can be triggered on-demand and produce data Safire's in-house data/AI team can consume. Safire's longer-term vision (described as "complete energy intelligence") is AI-driven monitoring and statistical characterization of battery health across fleets, fed by weather/electricity-price data to inform bidding/control of energy systems. Tal pushed Safire to also test at the cell level (not just packs) to model cells first and validate behavior at the pack level, and flagged cell binning / supplier specification as the highest-leverage way to avoid one bad cell dragging down a pack. Tal will follow up with his team on a realistic schedule.

## Key technical content

- **Tests Safire plans to run:** DCIR, capacity, and drive-cycle tests at multiple temperatures.
- **HPPC suggestion:** Tal recommended adding Hybrid Pulse Power Characterization, which is standard on the automotive pack side.
- **Modeling approach:** Industry-standard flow is to characterize and model from the cell, then validate on the pack and look for cell↔pack discrepancies. Doing only pack-level tests means a single weak cell can dominate pack performance.
- **Cell binning / supplier quality:** Customers spend significant effort binning cells into packs and writing the right requirements for COTS-cell suppliers. Suppliers vary — better suppliers pre-test and ship best cells; others ship the average if you don't ask. Asking for the right thing in the spec is the main lever.
- **Instrumentation caveat:** Whether the BMS can identify per-cell behavior through balancing lines depends on parallel topology and how many voltage/thermal sensors are wired in (Tal referenced GM packs with thousands of sensors as the high end).
- **Equipment on site (all bought in one lot, reportedly maintained):**
  - NHR 9200 cyclers — for packs/modules, 208 V three-phase, all 9200-series internals.
  - Maccor cell cycler — for cell-level testing; Tal called the Maccor "an easy one to deal with."
  - ESPEC thermal chambers.
  - Several cell holders / fixtures already present.
  - A separate PC found on site that may or may not be the host that originally shipped with the NHR.
- **NHR vendor situation:** NHR was acquired by NI; Tal noted the original NHR team used to be local and the lead hardware developer is now retired in Florida. Tal already emailed NHR and ESPEC on Safire's behalf — NHR replied that setup needs a Windows 10 host plus a virtual-machine package they provide.
- **Initial scope:** Safire plans to set up only one cycler and one thermal chamber initially, sell the surplus, and possibly hold a couple as spares. There is a separate cabinet with a power supply tied to packs whose origin is unclear.

## Decisions

- Stand up only one NHR 9200 cycler and one ESPEC thermal chamber initially; the rest of the equipment will likely be sold (with possibly a couple kept as spares).
- Run cell-level tests on the Maccor in addition to pack-level tests on the NHR, and use the same protocols on cells and packs so cell-to-pack discrepancies can be spotted.
- Tal's engagement will focus on bring-up and initial test execution; Safire's intent is to offload "as much as possible" so the firmware team can stay on its current SBIR work.

## Action items

- **Tal:** Sync with his team on whether Safire's target timeline (power + machines hooked up within a couple weeks; first test within ~a month of that) is realistic, and follow up by email.
- **Tal:** Continue the existing email threads with NHR/NI and ESPEC; share the Windows 10 + virtual-machine setup files NHR sent.
- **Safire team:** Provide a Windows 10 host for the NHR and confirm whether the on-site PC was the original NHR companion machine.
- **Safire team:** Decide which surplus NHR/ESPEC units to keep as spares vs. sell.
- **Safire team:** Reach back out to Tal as additional questions surface after the visit.

## Open questions

- Were the NHR cyclers previously integrated with the ESPEC chambers, or operated standalone? (Tal flagged this as important; Safire didn't know.)
- Is the on-site PC actually the host that originally shipped with the NHR equipment? (Unconfirmed.)
- Origin and intended use of the separate cabinet/power-supply tied to packs (Safire did not know its provenance).
- For COTS cells going into the first packs, will the BMS's balancing-line voltage sensing be sufficient to characterize individual cells, or is more instrumentation needed?

## Risks

- **Single weak cell dominating pack performance** if cells are not properly binned or supplier requirements are under-specified.
- **NHR support gap:** original NHR hardware lead is retired and the company was absorbed by NI, which may slow troubleshooting on the 9200s.
- **Timeline risk:** Tal expressed confidence the Maccor side is straightforward but said the NHR side will need investigation, so the "first test within ~1 month" target is not yet confirmed realistic.

## Notes / caveats

- The transcript is a single-channel Whisper output without speaker labels, and contains a long stretch of repeated "Do you guys know where it came from?" lines that appear to be a transcription artifact rather than real dialogue; that section was disregarded when summarizing. Speaker attributions above are inferred from context (Tal as the consultant; the Safire side includes at least one self-identified lead firmware engineer) and may not be perfectly accurate.

---

## Related — NHR lab setup (2026-06-25)

Documentation from deep-dive on Safire's NHR 9200 stack:

- [[Projects/NHR Battery Test Setup/00 - Hub|NHR Battery Test Setup — Hub]]
- [[Projects/NHR Battery Test Setup/NHR Setup Guide]]
- [[Projects/NHR Battery Test Setup/Open Items]] — Tal follow-ups (timeline, NHR VM, control PC)
- [[Projects/NHR Battery Test Setup/Battery Test Data Pipeline Design]] — data/AI team consumption goal
