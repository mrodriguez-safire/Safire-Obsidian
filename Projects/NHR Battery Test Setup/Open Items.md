---
type: action-items
project: NHR Battery Test Setup
title: Open Items
date: 2026-06-25
status: active
tags:
  - battery-testing
  - nhr-9200
  - open-items
  - action-items
priority: high
related:
  - "[[00 - Hub]]"
  - "[[First-Time Setup Checklist]]"
  - "[[Meetings/2026-05-11T15-22-Voltaiq-consultation-with-Tal]]"
---

# Open Items — NHR Battery Test Setup

Last updated: 2026-06-25

---

## Blocking power-on

- [ ] **Confirm 480 VAC service** — breaker, wire gauge, dedicated vs shared feed → [[480V Power and Electrical]]
- [ ] **Read rear nameplate** — verify VAC/current vs electrician plan (Tal mentioned 208V — reconcile)
- [ ] **Inventory modules** — photo 4904/4912/4960 labels per slot
- [ ] **Electrician completes AC wiring** per 09-0314 §2.7–2.9

---

## Blocking software / BMS

- [ ] **Identify CAN rack** — photo labels; confirm in NI MAX (cDAQ + NI-9862?)
- [ ] **Confirm control PC** — is on-site PC the original NHR host? (Tal open question)
- [ ] **Install NI-XNET 26.3** from `D:\Safire\BMS SW\`
- [ ] **Run PowerPanel-IVI install** + System Configurator device search
- [ ] **Enerchron nrAdvancedConfig → Online**
- [ ] **Run `extract_first_pages.py`** on Windows to title all PDFs

---

## From consultant meetings (still open)

From [[Meetings/2026-05-11T15-22-Voltaiq-consultation-with-Tal]]:

- [ ] Tal: confirm realistic timeline (power + hookup ~2 weeks; first test ~1 month?)
- [ ] Tal: share NHR Windows 10 + VM setup files from email thread
- [ ] Were NHR cyclers integrated with ESPEC chambers previously? (unknown)
- [ ] Origin of separate cabinet/power-supply tied to packs (unknown)
- [ ] Decide spare vs sell surplus NHR/ESPEC units

From [[Meetings/2026-05-11T12-46-Bevco-consultation-with-Hugo]]:

- [ ] Standardize DCIR / capacity / drive-cycle protocols for Maccor + NHR
- [ ] BMS balancing-line sensing sufficient for cell-level insight?

From [[Meetings/2026-04-27T12-34-Danny-Hand-Off]]:

- [ ] Complete CAN ID / DBC mapping for Spot/Comet packs → [[ComBat Util and BMS CAN Notes]]

---

## Medium-term

- [ ] Request replacement **08-0417** PDF from NHR/NI (corrupt on `D:\Safire`)
- [ ] Confirm Enerchron license + version vs 9200 firmware
- [ ] Stand up [[Battery Test Data Pipeline Design]] — TDMS → PostgreSQL
- [ ] Integrate ESPEC chamber with Enerchron (if not previously integrated)
- [ ] Operator SOP + safety training sign-off

---

## Site configuration (fill when inspected)

| Field | Value |
|-------|-------|
| Cabinet model | |
| Module count / type | |
| Nameplate VAC | |
| A per phase | |
| Control PC | |
| CAN rack model | |
| Enerchron version | |

---

## Related

- [[First-Time Setup Checklist]]
- [[00 - Hub]]
