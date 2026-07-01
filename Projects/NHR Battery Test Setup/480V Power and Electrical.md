---
type: project-doc
project: NHR Battery Test Setup
title: 480V Power and Electrical
date: 2026-06-25
status: draft
tags:
  - battery-testing
  - nhr-9200
  - electrical
  - 480v
  - facility
source_doc: "NHR 09-0314 Rev R §2, §6"
related:
  - "[[00 - Hub]]"
  - "[[NHR Setup Guide]]"
  - "[[First-Time Setup Checklist]]"
  - "[[Planning/Safire new facility infrastrucure]]"
---

# 480V Power and Electrical

> **Qualified electrician required.** Rear safety screens expose live AC terminals.

Source: NHR 9200 Hardware Reference Manual **09-0314 Rev R**.

---

## Electrical requirements

| Parameter | Specification |
|-----------|---------------|
| Phases | **3-phase** L-L |
| Frequency | 50 / 60 Hz |
| Nominal options | 200, 208, 220, 380, 400, 440, **480 VAC** (±10%); **factory order** |
| Undervoltage | −15% allowed at reduced power |
| Power factor | > 0.9 |
| Per module | ~10 kW AC at full load |

**Always defer to rear nameplate** for your unit's rated voltage/current.

> **Note:** [[Meetings/2026-05-11T15-22-Voltaiq-consultation-with-Tal]] mentioned **208V** historically — confirm actual nameplate before wiring 480V.

---

## Per-phase current at 480 VAC (all modules at full power)

| Configuration | 480 VAC per phase |
|---------------|-------------------|
| 9210 (1 module) | **13 A** |
| 9200-49xx-12 (1 module) | **13 A** |
| 9200-49xx-24 (2 modules) | **26 A** |
| 9200-49xx-36 (3 modules) | **38 A** |

Each additional 12 kW module ≈ **+13 A/phase @ 480V**.

---

## Breaker and wire sizing (480 VAC, recommended §2.7)

| System | Breaker (per module) | Wire (phase + ground) |
|--------|---------------------|------------------------|
| 9210 / 9200 ×1 | 15 A | **12 AWG** |
| 9200 ×2 | 15 A | **10 AWG** |
| 9200 ×3 | 15 A | **8 AWG** |

**Permanent install:**

- Labeled external disconnect at facility panel
- **Ground before energizing**
- 3-wire + ground through rear strain relief
- **No phase rotation requirement**

---

## Wiring procedure (summary)

1. Remove rear door; remove safety screen (4 screws).
2. Feed cable through strain relief (loose until terminated).
3. Terminal block (left, below door): **ΦA→A1, ΦB→B1, ΦC→C1**, safety ground.
4. Tighten strain relief; reinstall screen and door.
5. **Door interlock** — unit won't run with door open.

---

## Regenerative discharge warning

Discharge returns energy to AC mains. A **soft** utility source may see **voltage rise** → NHR shutdown; **other loads on same circuit may be damaged**.

**Mitigations:**

- Stiff/dedicated feed or transformer
- Isolated cycler circuit
- Facility engineer review of backfeed

---

## Cooling clearance

- Front intake: **24 in** (60 cm)
- Rear exhaust: **30 in** (76 cm)
- Operating: **0–35 °C** full power

---

## First power-on sequence

See [[First-Time Setup Checklist#Phase B — First power-on (9200)]].

---

## Related

- [[Planning/Safire new facility infrastrucure]] — coordinate 480V buildout
- [[Troubleshooting and Safety]] — AC out of range errors
