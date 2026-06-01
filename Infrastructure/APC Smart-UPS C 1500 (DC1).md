---
tags: [infrastructure, hardware, UPS, DC1]
---

# APC Smart-UPS C 1500 (DC1)

Single reference for the **APC Smart-UPS C 1500** that protects **`dc1.corp.zephyr.internal`** — identity, USB, NUT, and what data we can (and cannot) read from software.

## Role

- **Mains ride-through** and **clean shutdown** of the primary Ubuntu server on utility loss.
- **Management** via **NUT** ([[Infrastructure/NUT UPS]] / [[Tooling/NUT UPS (APC Smart-UPS)]]) on the same host.

This note is the **hardware + capability** record; the Tooling note is the **install/ops runbook**.

## Physical & commercial

| Field | Detail |
|--------|--------|
| Family / marketing | **Smart-UPS C 1500** |
| Common SKU / form factor | **SMT1500RM1U** (1U rack) — *verify on unit label if procurement needs exact SKU* |
| Nominal rating | **1500 VA** (nameplate capacity — not real-time load) |
| Battery chemistry (from NUT) | **PbAc** (lead-acid) |

## Deployment

| Field | Value |
|--------|--------|
| Host | `dc1.corp.zephyr.internal` |
| IP | `10.1.16.20` |
| VLAN / subnet | Servers **10.1.16.0/24** ([[Infrastructure/Ubiquity Dream Pro Max]]) |
| OS | Ubuntu **24.04** LTS |

## USB / kernel

| Field | Value |
|--------|--------|
| USB vendor:product | **`051d:0003`** (APC) |
| Kernel | USB HID; **`hid-generic`** binds the device |
| Typical device nodes | `/dev/usb/hiddev0`, `/dev/hidraw*` (NUT **`usbhid-ups`** uses **libusb** on the USB device, not the hidraw read path) |
| `dmesg` identity | American Power Conversion **Smart-UPS C 1500** |

**Udev:** package rule **`62-nut-usbups.rules`** sets **`GROUP=nut`** / **`MODE=0664`** on the **`/dev/bus/usb/...`** node for `051d:0003`. If the driver ever reports **libusb insufficient permissions**, reload rules and re-trigger udev for the UPS (see Tooling runbook).

## Identity from the UPS (NUT / `upsc`)

Values observed via **`upsc apc@localhost`** (may change with firmware or state):

| Variable | Example / note |
|----------|----------------|
| `device.model` | Smart-UPS C 1500 |
| `device.serial` | `AS1709241130` |
| `ups.firmware` | UPS 10.0 / ID=1005 |
| `ups.mfr.date` | 2017/03/01 |
| `ups.status` | `OL` on utility, `OB` on battery; may include `ALARM` if the unit raises a fault |
| `battery.type` | PbAc |
| `battery.voltage.nominal` | 24.0 |

*Re-pull anytime:* `ssh` to the server, then `upsc apc@localhost`.

## NUT mapping

| Item | Value |
|------|--------|
| UPS section name | **`apc`** |
| Driver | **`usbhid-ups`** |
| `ups.conf` | `port = auto`, `vendorid` / `productid`, **`pollonly`** |
| Mode | **Standalone** (`upsd` + driver + `upsmon` on host; localhost-only listener unless you change it) |
| Systemd (Ubuntu) | `nut-driver@apc`, `nut-server`, `nut-monitor` |

Passwords and file paths: **[[Tooling/NUT UPS (APC Smart-UPS)]]** (not duplicated here).

## What NUT exposes on this unit (practical)

**Present (typical):** status (`OL` / `OB`), battery charge %, runtime estimates, battery voltage, model/serial/firmware, timers, beeper status, driver metadata.

**Not observed on this host over USB HID:** real-time **power** (watts / VA), **load %** (`ups.load`), or **current (A)** — `upsc` does not list `ups.load`, `output.realpower`, or `*current*` for this device/driver path. Treat **nameplate 1500 VA** as **rating**, not measured draw.

For **measured** power or current, use external metering (metered PDU, energy monitor, clamp meter, etc.).

## Quirks & checks

- Occasionally **`ups.alarm`** may appear (e.g. battery-related messages). If status shows **`ALARM`**, confirm on the **front panel** or APC docs; stale alarms can affect peace of mind more than NUT behavior.
- **`nut-scanner`** may fail without extra libs; **manual `ups.conf`** is sufficient.

## Related

- [[Infrastructure/NUT UPS]] — infra index for NUT on DC1  
- [[Tooling/NUT UPS (APC Smart-UPS)]] — configs, systemd, udev, verification  
- [[Infrastructure/Ubiquity Dream Pro Max]] — network context  
- [[Infrastructure/ClearML]], [[Infrastructure/Nginx]], [[Infrastructure/WireGuard]] — services on the same host  
- [[Builds/Mobile Power System]] — separate mobile LiFePO4 project (unrelated to this rack UPS)
