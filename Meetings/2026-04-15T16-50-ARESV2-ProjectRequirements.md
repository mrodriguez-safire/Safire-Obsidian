---
type: meeting
date: 2026-04-15
meeting_title: ARIES case V2 requirements and de-scoping
source_recording: ARESV2-ProjectRequirements.m4a
transcription_model: ggml-large-v3-turbo.bin
language: en
participants:
  - Justin
  - Mario
  - Danny
tags:
  - aries
  - case-v2
  - requirements
  - hardware
  - power-electronics
topics:
  - User stories vs requirements structure
  - External controls, locking switches, and battery disconnect
  - Displays, LEDs, blackout mode, and scope cuts
  - Input/output connector strategy and quantities
  - Runtime, battery capacity, and eval feedback
cursor_prompt_version: meeting_note:v1
transcript_path: "[[Tooling/transcripts/2026-04-15T16-50-ARESV2-ProjectRequirements.txt]]"
---

## Summary

The group walked through **ARIES case V2** requirements, anchored on the idea that **customer-validated user stories** should drive requirements and then design. They referenced a **January 2026 phase-two monthly status / test report** and contract deliverables on Google Drive as a source of “what was implemented” vs. what might change, and aligned on capturing items in a **Google Sheet** (requirements / de-scoping) rather than relying on Obsidian alone.

They reviewed **externally accessible controls** (switches/screen usable with the lid closed), **locking ruggedized switches**, and a **dedicated hard battery disconnect** (rocker-style, distinct from soft power), and treated **waterproofing / mechanical** tradeoffs as mechanical/UX follow-ups. They favored **one AC master switch for all AC outputs** (not per-outlet), **blackout mode** to suppress external visual indicators (firmware-readable switch), and **no communication kill switch for now** given no defined radio outputs—while leaving room to **design for possible Bluetooth** in internal documentation if product strategy warrants it later.

On **HMI**, they converged on a **single exterior panel** (no duplicate rear/internal panel for the same purpose), **e-ink on the outside** (low/no light), an **interior display** with **non-touch interactive navigation** (e.g. d-pad + select) rather than a capacitive touchscreen like V1, and were **skeptical of separate subsystem RGB indicators**—preferring status on the **screen** unless someone makes a strong case. They were generally OK with a **five-position LED state-of-charge** style indicator.

**Connectors and power architecture** were debated at length: **inputs** should support **USB-C PD**, **28 V NATO-style vehicle/trailer charging**, and **AC shore power**; **solar** was discussed as typically coming from the customer’s **MPPT output** (not necessarily an MPPT inside the case). **PoE** was considered **out of scope** / silly without signal use cases. For **outputs**, they discussed **NEMA 5-20** vs 5-15, **USB-C PD** counts, **Net Warrior**, and **removing internal AC/USB outlets** if there is no strong use case—favoring **external** ports and a **minimal redesign** mindset. **Hot-swap / one-pack-at-a-time output** logic was acknowledged as needing firmware/electrical detail later; **user-selectable charging modes** (cascade vs. simultaneous) was seen as reasonable to configure via the interior UI.

They cited **eval feedback** (EcoFlow comparison): **size/weight**, **runtime (~2.7 h in a cited config)**, and **accidental switch actuation**—linking **locking switches** as a likely mitigation. **Battery capacity math** (eval vs. pack kWh) was flagged as needing **deeper review against Captain Shaw’s notes and test documentation** before finalizing claims.

The meeting **ended with agreement to continue the next day** (brains tired; **data lines** and remaining spreadsheet rows still open).

## Decisions

Where the transcript shows clear agreement (wording kept conservative):

- Treat **externally accessible controls**, **locking switches**, and a **hard battery disconnect** as directionally **in scope** / reasonable, with mechanical/waterproofing as follow-on engineering.
- Use **one switch for all AC outputs** (not per-port AC breakouts); defer per-port arguments to a possible future revision if customers push back in working meetings.
- **No communication kill switch** in the current plan given undefined radios; **optional future Bluetooth** may be captured as internal design intent only.
- Add **blackout mode** (switch + firmware behavior to suppress external indicators).
- Prefer **one exterior HMI**; avoid duplicating switches/screens on the back for “open lid” use.
- **Exterior e-ink** plus **interior interactive (non-touch) display** for navigation and richer telemetry vs. V1 capacitive touch OLED.
- **Drop PoE** from the case requirements as discussed (no contract driver; no signal story).
- Prefer **NEMA 5-20** for the 120 V class outlet discussion as stated toward the end of the segment captured.
- **Remove internal AC/USB outlet duplication** if there is no compelling use case—keep ports **externally** where possible.
- **Battery disconnect** discussed as **system-level** (not per-battery-slot individual disconnect via the hard switch).

Exact **port counts** (e.g. “three USB-C, three Net Warrior, six NEMA” style tallies) were under active revision at wrap-up; treat final quantities as **provisional** until reflected in the written requirements sheet.

## Action items

- **Justin**: share / confirm navigation to the **government awarded contracts → deliverable documents → phase two monthly status (January 2026)** path and relevant inputs for the requirements meeting (as offered in the call).
- **Requirements sheet**: continue logging **must-haves / de-scopes** from this review (several people volunteered to write items down; not every assignee was named unambiguously).
- **Follow-up**: party leaving mentioned sending a **compliance handoff** and other findings **by tomorrow** (recipient not fully specified in the transcript).
- **Research**: **Net Warrior** variants (power vs. protocol implications) and **clarify eval/runtime methodology** using **Captain Shaw** notes and Google Drive artifacts (explicitly called out before adjournment).
- **Next session**: resume (including **data lines** and top-of-spreadsheet items) **the next day** per closing discussion.

## Open questions

- Final **quantities and inside vs. outside placement** for each connector class (USB-C PD, Net Warrior, NEMA, inputs) were still being tallied at meeting end.
- **Solar path**: customer MPPT output voltage/connector vs. any **adapter/dongle** strategy—and what is **electrically feasible** without undesirable integration complexity—remains engineering homework.
- **USB-C PD bidirectionality** and **throttling** when **one pack vs. many loads**—acknowledged as firmware/electrical design detail, not fully closed in this session.
- **Subsystem / blackout-related LED requirements** in the customer text were partly **ambiguous**; team leaned toward **screen-hosted** indicators but did not fully reconcile every bullet with the customer wording.
- **Runtime and pack count** (e.g. three packs vs. efficiency hits) vs. **eval report numbers**—needs document-backed reconciliation.

## Risks

- **Scope creep vs. contract**: working meetings may surface new asks; team discussed being deliberate about what is **in contract** vs. **negotiated in monthly working sessions**.
- **Waterproofing / ergonomics** of exterior HMI (angle, ingress) called out as mechanical risk if the panel layout is awkward.
- **Customer requirement text** may contain **typos or under-specified items** (written without full engineering pass)—misinterpretation risk without written clarification.
- **Runtime expectations** vs. **physical size and port load** could conflict with earlier eval feedback (size, weight, accidental shutdowns).
