# NUT UPS — APC Smart-UPS C 1500 (USB)

Operational runbook for **Network UPS Tools (NUT)** on the headless Ubuntu server that hosts the APC **Smart-UPS C 1500** (USB HID, `051d:0003`). Also indexed from [[Infrastructure/NUT UPS]].

**Hardware inventory, USB/kernel IDs, serial/firmware, and data limitations:** [[Infrastructure/APC Smart-UPS C 1500 (DC1)]].

## Where it runs

| Field | Value |
|--------|--------|
| Host | `dc1.corp.zephyr.internal` |
| IP | `10.1.16.20` |
| UPS | APC Smart-UPS C 1500 (`SMT1500RM1U` family), USB |
| OS | Ubuntu 24.04 LTS |

## Role

- **`usbhid-ups`** talks to the UPS over USB (libusb).
- **`upsd`** exposes UPS data locally (default: `127.0.0.1:3493`).
- **`upsmon`** watches status and runs **`SHUTDOWNCMD`** when the UPS signals a forced shutdown / critical state.

Standalone mode only (no remote `upsd` clients). To expose the UPS to the LAN later, switch `MODE` in `nut.conf` and extend `LISTEN` in `upsd.conf` (see NUT docs), then firewall **TCP 3493**.

## Systemd units (Ubuntu package layout)

| Unit                     | Purpose                                               |
| ------------------------ | ----------------------------------------------------- |
| `nut-driver@apc.service` | Driver instance for UPS section `[apc]` in `ups.conf` |
| `nut-server.service`     | `upsd`                                                |
| `nut-monitor.service`    | `upsmon`                                              |

Enable once: `sudo systemctl enable nut-server nut-monitor` (driver instances are managed via `nut-driver-enumerator` / `nut-driver@apc`).

## Configuration files (`/etc/nut/`)

### `nut.conf`

```ini
MODE=standalone
```

### `ups.conf`

```ini
[apc]
    driver = usbhid-ups
    port = auto
    desc = "APC Smart-UPS C 1500"
    vendorid = 051d
    productid = 0003
    pollonly
```

- **`port = auto`** — USB HID drivers match by vendor/product (and optional `serial` if you add more than one UPS).
- **`pollonly`** — avoids the “interrupt pipe disabled” warning on this APC HID profile.

### `upsd.conf` (local only)

```ini
MAXAGE 25
LISTEN 127.0.0.1 3493
LISTEN ::1 3493
GROUP nut
```

### `upsd.users`

Defines the `upsmon` user and password (must match `upsmon.conf`):

```ini
[upsmon]
    password = <secret>
    upsmon master
```

Generate a strong secret on the server (example): `openssl rand -hex 16`. **Do not commit real passwords to this vault** — keep them in a password manager or only on the host.

### `upsmon.conf`

```ini
RUN_AS_USER root

MINSUPPLIES 1
SHUTDOWNCMD "/sbin/shutdown -h now"
POWERDOWNFLAG /etc/killpower

MONITOR apc@localhost 1 upsmon <secret> master
```

The UPS name **`apc`** must match the section in `ups.conf`.

### Permissions

```bash
sudo chmod 640 /etc/nut/ups.conf /etc/nut/upsd.conf /etc/nut/upsd.users /etc/nut/upsmon.conf
sudo chown root:nut /etc/nut/ups.conf /etc/nut/upsd.conf /etc/nut/upsd.users /etc/nut/upsmon.conf
```

## USB permissions (libusb)

The driver runs as user **`nut`**. The NUT package ships **`/lib/udev/rules.d/62-nut-usbups.rules`**, which sets **`MODE=0664`** and **`GROUP=nut`** on the USB device under **`/dev/bus/usb/...`**.

If you see **`libusb1: ... insufficient permissions`**, the bus node may still be `root:root` from an old plug-in event. Fix without reboot:

```bash
sudo udevadm control --reload-rules
sudo udevadm trigger --action=change /sys/bus/usb/devices/1-3
```

(Adjust the sysfs path if the UPS is on another port — find it with `readlink -f /sys/class/usbmisc/hiddev0/device/..` or `lsusb`.)

## Restart and verify

```bash
sudo systemctl restart nut-driver@apc nut-server nut-monitor
upsc apc@localhost
upsc apc@localhost ups.status
```

Expect **`OL`** on utility power, **`OB`** on battery. Example:

```bash
upsc -l localhost
systemctl status nut-driver@apc nut-server nut-monitor
```

Logs:

```bash
journalctl -u nut-driver@apc -u nut-server -u nut-monitor -b --no-pager
```

## Backups

Before large changes, copy `/etc/nut/*.conf` to a dated directory under `/root/` (example pattern: `/root/nut-config-backup-YYYYMMDD-HHMMSS/`).

## Pitfalls

- Do not run **apcupsd** (or other UPS daemons) on the same host as NUT.
- Only one stack should open the USB device.
- After editing `ups.conf`, run **`sudo systemctl restart nut-driver-enumerator.service`** or restart **`nut-driver@apc`** so the driver reloads.
- **`nut-scanner`** may fail if optional libs are missing; manual config is fine once USB IDs are known.

## Related

- Infra index: [[Infrastructure/NUT UPS]]
- Same host (services / VLAN context): [[Infrastructure/ClearML]], [[Infrastructure/Nginx]], [[Infrastructure/WireGuard]], [[Infrastructure/Ubiquity Dream Pro Max]]
