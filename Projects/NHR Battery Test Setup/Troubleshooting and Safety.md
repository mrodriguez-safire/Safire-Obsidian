---
type: project-doc
project: NHR Battery Test Setup
title: Troubleshooting and Safety
date: 2026-06-25
status: draft
tags:
  - battery-testing
  - nhr-9200
  - troubleshooting
  - safety
source_doc: "NHR 09-0314 Rev R §13"
related:
  - "[[00 - Hub]]"
  - "[[First-Time Setup Checklist]]"
  - "[[Network Ethernet and CAN]]"
  - "[[Enerchron and Software Stack]]"
---

# Troubleshooting and Safety

---

## Safety reminders

- **Live AC** behind rear safety screen — electrician only
- **Up to 600–1000 V DC** on UUT terminals (module dependent)
- **E-stop** opens AC and DC contactors
- **LED failure possible** — voltage may exist when LED off
- Change default web password **`password`** in production
- **Rear door interlock** — must be closed to operate

---

## Errors requiring Reset (after fixing cause)

| Error | Cause | Fix |
|-------|-------|-----|
| E-Stop pressed | Mushroom depressed | Reset E-stop |
| Door open | Rear/front door | Close, latch |
| User interlock open | Interlock circuit | Close circuit |
| AC out of range | Facility power | Check V/f |
| Over temp | Cooling/ambient | Clearance, HVAC |

**Reset:** PowerPanel → **More → Reset**, or IVI reset command.

---

## Network

| Symptom | Check |
|---------|-------|
| LAN LED off | Cable, subnet, IP conflict |
| Not in Configurator | Same Ethernet segment; firewall; Online mode |
| IP conflict (force 192.168.0.2) | One module at a time, DIP SW1 |

---

## Enerchron

| Symptom | Fix |
|---------|-----|
| Registry error on boot (`LocalStreamServerAddress`) | `nrAdvancedConfig.exe` → **Online** |
| CAN DB won't open (`NIXNET.dll`) | Install/repair NI-XNET |
| Cycler not found | System Configurator names must match Enerchron |

---

## PowerPanel / IVI

| Symptom | Fix |
|---------|-----|
| Remote lockout active | External PC holds lockout; release from host |
| Module not responding | Configure in System Configurator first |
| Watchdog trip | Check Ethernet; FW ≥ v1.30 recommended (ReadMe) |

---

## Support

- NHR / NI: **(949) 474-3900**
- Safire: mrodriguez@safire.co

---

## Related

- [[480V Power and Electrical]] — regenerative backfeed
- [[Open Items]]
