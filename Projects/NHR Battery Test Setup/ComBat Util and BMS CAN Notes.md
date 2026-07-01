---
type: project-doc
project: NHR Battery Test Setup
title: ComBat Util and BMS CAN Notes
date: 2026-06-25
status: active
tags:
  - battery-testing
  - can-bus
  - bms
  - combat-util
  - reverse-engineering
  - ni-xnet
remote_path: "D:\\Safire\\BMS SW"
related:
  - "[[00 - Hub]]"
  - "[[Network Ethernet and CAN]]"
  - "[[Meetings/2026-04-27T12-34-Danny-Hand-Off]]"
  - "[[ARES/ARES Battery Pack — BMS Sourcing]]"
---

# ComBat Util and BMS CAN Notes

Safire-specific BMS communication work on the NHR test cell's **CAN rack** (not the 9200).

---

## ComBat Util

| Item | Detail |
|------|--------|
| Location | `D:\Safire\BMS SW\ComBat Util 1.4.2\ComBatUtil.exe` |
| Runtime | LabVIEW **20.0** compiled EXE |
| CAN driver | **NI-XNET** raw frame API |
| Protocol | **Boston Dynamics (BD) Protocol** — Comet battery utility |
| NI-XNET installer | `D:\Safire\BMS SW\ni-xnet_26.3_online.exe` |

Uses **no `.ncf` import** — raw XNET read/write.

---

## Ghidra reverse-engineering workflow

Full doc on remote machine: `D:\Safire\BMS SW\docs\ComBatUtil_Ghidra_IDA_Workflow.md`

### Priority VIs (CAN ID packing)

| Priority | VI | Purpose |
|----------|-----|---------|
| P0 | `BD_CAN_API_Build_Host_Identifier` | Host command ID composition |
| P0 | `BDDechipherCANPeripheralIdentifier` | Peripheral response decode |
| P0 | `BDCANCheckFrameIsHB` | Heartbeat classification |
| P1 | `BDCANGenericDecipherPayload` | Payload routing |
| P1 | `Battery Decipher HB helper` | HB voltage/current scaling |
| P1 | `BD_CAN_API_Send_Receive` | XNET glue |

### Confirmed RE findings (2026-06)

| Finding | Detail |
|---------|--------|
| CAN ID width | **32 bits** — bit-pack loop |
| HB voltage scale | **0.014 V/count** |
| HB current scale | **0.004 A/count** |
| HB frame check | compares imm **0x16** (22) and **0x21** (33) |

**Not yet mapped:** full arbitration ID bit-field boundaries — need bus capture or full jumptable trace.

Decompilations: `BMS SW\tools\ghidra\decomp\*.c`

---

## Integration with NHR test cell

```
9200 (Ethernet)     → pack power (charge/discharge)
NI-XNET CAN rack    → BMS telemetry + limits
ComBat Util /       → decode BD protocol, validate IDs
Enerchron CAN       → automated sequences with BMS conditions
```

Closed-loop example (Enerchron):
> Charge at 50 A until BMS reports target cell voltage

Requires completed DBC / ID map — **placeholder IDs in draft DBC until RE complete**.

---

## Dynamic validation (Windows)

1. Install LabVIEW Run-Time 20.0 + NI-XNET 26.x
2. Run ComBatUtil against Comet battery on CAN
3. Log with NI-XNET Bus Monitor / `.ncd` capture
4. Correlate observed arbitration IDs vs Ghidra formulas

---

## Related vault notes

- [[Meetings/2026-04-27T12-34-Danny-Hand-Off]] — Spot/Comet pack, CAN/DBC, Spectra Power BMS
- [[Meetings/2026-05-11T12-46-Bevco-consultation-with-Hugo]] — BMS balancing / data collection
- [[ARES/ARES Battery Pack — BMS Sourcing]] — separate ARES pack BMS track

---

## Open RE deliverables

- [ ] ID packing formula (pseudocode)
- [ ] msg_type_index → observed CAN ID table
- [ ] Updated DBC (replace `0x600+index` placeholders)
- [ ] Optional `.ncd` / Wireshark plugin after IDs confirmed

See [[Open Items]].
