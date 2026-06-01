---
type: meeting
date: 2026-04-21
meeting_title: ARES inverter architecture and UN 38.3 direction
source_recording: ARES discussion inverter.m4a
transcription_model: ggml-large-v3-turbo.bin
language: en
participants: []
tags:
  - ares
  - inverter
  - power-architecture
  - dc-bus
  - charging-accessory
  - un-38-3
  - battery-certification
topics:
  - DC bus, exclusive source switching, and MPPT input voltage limits
  - Bi-directional vs one-way AC paths and stripping an all-in-one inverter
  - External AC-to-DC charging cable vs built-in conversion
  - Buck rails from the bus (12 V, USB-PD voltages)
  - UN 38.3 testing strategy and pack-first certification
cursor_prompt_version: meeting_note:v1
transcript_path: "[[Tooling/transcripts/2026-04-21T10-18-ARES-discussion-inverter.txt]]"
---

## Summary

The conversation covered **ARES case power architecture** around an **all-in-one or bi-directional inverter**, a **DC bus**, and how **AC vs DC sources** would be switched and routed. They clarified that **PV MPPT** on the hardware (roughly **100–480 V DC**) is **not** a dependable path for arbitrary **low-voltage DC-in** charging, so **extra conditioning or switching** would be needed if generic DC-in is required. They compared a **heavier integrated path** (more switching and bi-directional AC) with a **simpler layout**: **DC-in to the bus**, **one-way AC inverter** for AC output, and **wall charging via an external AC-to-DC cable** into the case’s DC input.

They **aligned on the simpler direction**: use an **AC-to-DC “charging cable” accessory** (same cable concept as for packs was mentioned) rather than building that conversion into the case, with the case fundamentally charging on **DC**. They also discussed **UN 38.3**: buying **pre-certified cells**, doing **limited additional cell/pack testing** (altitude, thermal, vibration, shock, external short, overcharge were named), **outsourcing** over roughly **a month**, and **shipping the pack for certification early** while **case development continues**. A **small internal lithium cell** was raised as a possible certification complication; **removing it from what ships** or **making it removable** was discussed as a mitigation. **Navy certification** overlap was mentioned only loosely as “similar” to some UN 38.3 themes, not as a committed parallel program. The recording ends with **“linear planning”** called as the next topic; that follow-on is **not** captured here.

Speakers are **not named** in the transcript; participants are listed as unknown.

## Decisions

- **Charging path**: Proceed with an **external AC-to-DC converter (charging cable)** feeding **DC-in** on the case, rather than relying on a built-in all-in-one path for AC wall charging—speakers explicitly agreed this approach (“on the left”) was preferable.
- **UN 38.3**: **Pursue** UN 38.3-oriented testing for the **pack**, using **pre-certified cells**, **minimal additional testing** the team still wants for safety, and **outsourcing** the test campaign; **no one objected** when this was proposed.

## Action items

- One speaker said they could **handle implementation** of a **normalization / control block** (e.g. **voltage sense to an MCU** to command boost/buck behavior). **Who** that is is **not stated** in the transcript.

## Open questions

- **Exact DC-in normalization** (e.g. boost/buck topology and control) when inputs fall **outside** what existing MPPT hardware accepts—left as engineering detail.
- **Full rail list** and **buck converter specs** for **12 V**, **USB-PD** (e.g. **20 V** rail mentioned), and other loads—discussed as to-be-specified.

## Risks

- **Treating PV MPPT as “DC charging”** is unsafe for the product story: inputs **below ~100 V** may **not register** on that path, so **low-voltage DC-in** needs a **different** electrical strategy.
- If the case includes a **small Li-ion cell**, **UN 38.3 scope** for the **whole case** could expand; mitigations discussed (**don’t ship with it**, **removable**, etc.) were **options**, not finalized in this clip.
