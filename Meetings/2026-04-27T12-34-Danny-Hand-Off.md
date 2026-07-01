---
type: meeting
date: 2026-04-27
meeting_title: Danny hand-off — Spot cold-weather battery, CAN/DBC, and lab walkthrough
source_recording: Danny Hand Off.m4a
transcription_model: ggml-large-v3-turbo.bin
language: en
participants:
  - Danny
tags:
  - hand-off
  - battery
  - spot-robot
  - c2-arctic
  - can-bus
  - bms
  - spectra-power
  - lab-tour
topics:
  - Spot the Dog cold-weather (X-CAPS / CAPS) pack from Spectra Power and BMS work
  - Test plan ideas (DCIR, capacity runs, drive cycle, thermal chamber / cold)
  - CAN, DBC, heartbeat control, and reverse-engineering limitations
  - C2 Arctic program, Alaska winter timeline, and contract expectations
  - NHR cycler, connectors, and second-site / Helios–PicoGrid hardware tour
cursor_prompt_version: meeting_note:v1
transcript_path: "[[Tooling/transcripts/2026-04-27T12-34-Danny-Hand-Off.txt]]"
---

## Summary

Danny walked through a **Spot the Dog** cold-weather battery program context: a **Spectra Power** build using pouch cells in a **14S2P**-style configuration (NMC, ~2.5–4.2 V per cell), with the stock **BMS** repurposed and connections moved to the custom cells. The **C2 / cold-weather** lineage was discussed (names like **X-CAPS**, **CAPS**, and older labels such as C2ARC were mentioned in passing). The near-term **test** direction included **DCIR** to map per-string resistance, **capacity** runs (e.g. C/2 or C/5 discharges to a safe pack minimum based on 2.5 V per cell, **not** to zero), optional **mission/drive** profiles, and bracketing with DCIR before and after. A **thermal chamber** next to the **cycler** was called out for eventual cold testing; success criteria tied to use “in the dog” and, longer term, **cold** operation (Maury was mentioned in that context).

**Electrical / software**: Power and large contacts were reviewed; a **weird D-sub** / custom connector and **CAN** signaling were highlighted. A **DBC** (CAN database) is **needed** for test and interpretation, but Spot on-board doesn’t need it. **Heartbeats** and state requests over CAN, tools like **PCAN-Explorer** / **Vector**-class tools, and the difficulty of full **reverse engineering** without a DBC were discussed. A **mating adapter** and **CAN-to-serial** dongle (in the kit) were shown; **Spectra Power** was named as a possible source for a DBC. **Google Drive** / **Nader**-era docs referenced **“Combat Util”** (as transcribed) for external battery monitoring; live search in-meeting did **not** locate a clear copy, and whether that tool still exists or where it lives was left **unclear**.

**Program / ownership**: **Lori** was described as the person who has been **proactive** on moving the program forward; there was also discussion of **C2 Arctic** (C2R) status and needing to be **proactive** for **Alaska** / **winter** delivery. **Contract** language (e.g. **Justin** reviewing) vs. prototype-style outcomes was discussed qualitatively—**not** as a firm legal read in this conversation.

**Second location / tour**: The group moved to **another building** to continue (**NHR** cycler, **Anderson**-style high-current connectors, **Kelvin** / sense concepts, **ESP32** for possible automation). **Helios** / **PicoGrid**-related hardware was toured (**Starlink Mini** in a case, teardown units, **DJI** pack teardown, rack **LFP** pack with **CAN**, assorted power equipment). Origins and exact **PicoGrid** / government **contract** mechanics were partly **uncertain** in the room (**Liz** was cited as the best source for how the **purchase** worked).

Other participants were clearly present (back-and-forth questions, “us four”); only **Danny** is **named** in the transcript as someone in the room.

## Decisions

- Continue the hand-off at the **other building** now (agreed verbally toward the end of the recording).

## Action items

- **(Implicit / ongoing)** Obtain or define a **DBC** for the battery CAN (Spectra Power or internal docs were suggested as places to look).
- **(Implicit / ongoing)** Locate or clarify **Combat Util** (or equivalent) documentation or software mentioned in **Nader**-related / **Spectra** materials on **Google Drive**—**not** resolved in the meeting.
- **(Ongoing test work, not fully assigned in transcript)** Run the discussed **cycler** characterization (DCIR, capacity, optional drive profile, pre/post DCIR) when hardware and DBC/controls are ready.

## Open questions

- **Where** is the **Combat Util** (or similarly named) software or full documentation, and does it still exist in a usable form?
- Is the **DBC** the same or compatible across **Spot** dog batteries, and can it be obtained from **Spectra Power** (or legacy project files) without full **bus sniffing**?
- **Exact** **C2 Arctic** scheduling vs. other program **areas** (described in the transcript as “pretty far behind”) was not nailed down in this session.
- **PicoGrid** relationship and **Helios** unit **ownership** / **delivery** after payment—discussed with **some** uncertainty; to confirm with **Liz** / program leadership as stated in the room.

## Risks

- **No DBC** makes **CAN**-based test and control **error-prone and time-consuming**; **reverse engineering** heartbeats and signal layouts was called out as especially hard.
- **Cold** and **full** performance of the **Spectra**-built pack were openly treated as **uncertain**; failure modes could drive reporting-only vs. **redesign** paths, depending on **contract** and program expectations (discussed at a high level, not as a decision).

---

## Related — NHR lab setup (2026-06-25)

- [[Projects/NHR Battery Test Setup/00 - Hub|NHR Battery Test Setup — Hub]]
- [[Projects/NHR Battery Test Setup/ComBat Util and BMS CAN Notes]] — Combat/ComBat Util, CAN RE, DBC gap
- [[Projects/NHR Battery Test Setup/Network Ethernet and CAN]]
- [[Projects/NHR Battery Test Setup/Equipment Architecture]] — NHR cycler + Anderson connectors (lab tour)
