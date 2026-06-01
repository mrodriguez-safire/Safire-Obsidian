---
type: meeting
date: 2026-04-22
meeting_title: Pre-ARES sync — internal prep
source_recording: Pre ARES sync internal discussion.m4a
transcription_model: ggml-large-v3-turbo.bin
language: en
participants: []
tags:
  - meeting
  - ares
  - contract
  - battery
  - certification
  - de-scoping
  - pre-sync
topics:
  - ARES / Brent–John contract alignment and de-scoping
  - UN 38.3, NPAC/S9 310, and Navy vs commercial lithium testing
  - ARIES pack/case, form factors, and certification scope (cells vs packs)
  - Timeline, POP date, and six-month extension proposal
  - Modularity, cell stacks, BMS interface, and bench-top vs deliverable
cursor_prompt_version: meeting_note:v1
transcript_path: "[[Tooling/transcripts/2026-04-22T13-57-Pre-ARES-sync-internal-discussion.txt]]"
---

## Summary

Internal run-through before an afternoon ARES sync (about 2:00) with Brent and John, framed around three “lenses”: John minimizing scope to ship; Brent reading the contract and the mod gap; the team balancing documented requirements with a de-scoped, deliverable prototype. The main external question is which proposed de-scopes still have explicit references in the current contract (including alternate pack form factors: BB250, stub, 6T, etc.) and what the mod must keep.

There was long discussion of compliance: UN 38.3 (cells and packs; pre-certified cells; pack-level retests; lab sample counts in roughly the 10–12 pack range; cost, including about $185 per dry Ultra cell; prototype or shipping exemption vs contract language on UN 38.3). NAPC S9 310 / Navy SIRT-style work (also referred to as NFC/NAP in places) was described as roughly a one-year, expensive process; overlap with UN 38.3 was only partial. Internal leanings discussed (not all settled) included not planning full Navy pack certification on the same path as a near-term Aries pack, anchoring UN 38.3 on Ultra cells, splitting slide material into cell vs pack tracks, and having Brent confirm whether tasks mean certification completed vs tests started, failed, and iterated, and who drives the calendar (the team, the customer, or the lab). The Defense Production Act was raised as a possible real-world accelerant for labs and funding, with explicit pushback against relying on it in formal commitments.

Commercial and schedule notes included: proposed six-month extension (POP mentioned as about August 11), trading SLTV in the bag for Ultra cells, a case, and four packs, and updating the Gantt and monthly deliverable-date report. Aries V1 case reuse was seen as limited (sparse documentation, ad hoc build, possible COTS BMS path); government deliverables still need traceable LRIP/NSN-style BOM discipline. Hot-swap modularity was argued as a differentiator versus integrated competitors (Rebel, Chariot, Solar Stik, and similar); removing it could satisfy a narrow contract read but not a marketable line. Standardizing a modular cell stack and BMS as a swappable “black box” (about 29 wires in the thread) and rough program-wide stack counts in the high tens was discussed, very approximately. A visitor, Charlie (called Chuck in places), was mentioned as a Navy-relevant contact if form factors were adjusted (e.g. submersible)—out of contract scope but part of a broader product narrative. The group agreed to a checkbox-style compliance summary for Brent/John, broke for lunch, and expected to use this framing in the 2:00 session.

The transcript has no speaker labels, so the front matter `participants` list is empty rather than inventing who was in the room.

## Decisions

- Agreement to add a one-page, checkbox-style summary of compliance work mapped to **cell** vs **pack** (and what the team is deferring) for the Brent/John discussion; timing before the 2:00 session was left uncertain (“by two” was said to be possibly tight in places).

## Action items

- Prepare the compliance test matrix (checkbox summary) for Brent and John; use Denny’s input on the testing content where possible.
- This week: e-mail or call cert labs to learn how many pack samples UN 38.3 would require; ask Todd about pack counts and the prototype-shipment / exemption context when cells are pre-certified.
- Update compliance slides: separate cell vs pack tracks, adjust NPAC / NFC language on cells and prototypes, reconcile phase ordering with the Gantt and post–morning-edit messaging; update the monthly report chart to match new due dates and assumptions.
- In the Brent conversation, if the contract timeline is treated as fixed, surface that a year-long Navy cert path may be a non-starter inside this program; also confirm whether “certify” in task text means a passed certificate vs starting and iterating test campaigns.

## Open questions

- For de-scoped items, what does the current contract text still require (e.g. form factors; smart vs dumb BMS on 6T / BB2590-type packs)? This is a central ask for Brent.
- Can NAP+ / SIRT-style certification be removed or moved out of this contract without killing a future product line?
- Zizia and Element: cell sample volumes, read-on timeline, and whether the team is agreed not to use Zizia cells in time (the recording shows mixed, unresolved agreement).
- Whether 12 (or similar) pack samples for UN 38.3 are required by a lab or spec, and whether the cost and schedule are acceptable given speculative DPA acceleration.
- On the Gantt, who drives cert-oriented phases: the team, the customer, or the test house, especially when phase four and five ordering looks overlapping or out of order (confirm with Brent).
- Ares V1 hardware: is anything in the field unit or drives concretely reusable for BOM and design, beyond general architecture; requesting the unit back was considered (customer may hold it).
- Hiring: whether additional headcount is likely where it shortens a clear long-pole in the plan (Zizia throughput used as a metaphor); nothing quantified.
- Sourcing: Lori’s stance on Chinese supplier communication vs R&D need for COTS; where the line sits between bench iteration and a deliverable LRIP unit.

## Risks

- Mismatch between contract (or later PO) language and achievable certification: UN 38.3 and Navy-style certs read as “passed by POP” when only test starts or round trips are possible.
- High cost and long calendar for many pack samples, including destructive or non-returned units, for Ultra and enclosure.
- Basing a plan on DPA or import-policy shifts: group explicitly warned not to treat such outcomes as plan-of-record.
- Ares V1: poor documentation and limited design reuse, raising rework and schedule risk.
- NSN and traceable BOM rules vs fast bench builds: conflating the two slows iteration; separating R&D paths from the LRIP deliverable was part of the mitigation discussion (but policy with Lori and contract language remain open).
- Tension between “get the contract done fast” and “build a sellable product with differentiation (e.g. hot-swap)”—unresolved in this call.
- Heavy reliance on in-house stack builds at scale: some suggested using external pack houses with a fixed interface, but throughput, cost, and responsibility remain open (discussion only, no commitment).
