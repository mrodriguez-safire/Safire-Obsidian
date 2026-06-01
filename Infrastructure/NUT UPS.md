# NUT UPS

APC **Smart-UPS C 1500** on the primary server (`dc1.corp.zephyr.internal`, **10.1.16.20**), managed with **Network UPS Tools (NUT)** for monitoring and clean shutdown on power loss.

**Hardware & capability reference (serial, USB IDs, what NUT can read):** [[Infrastructure/APC Smart-UPS C 1500 (DC1)]]

**Full runbook (configs, systemd, udev, verification):** [[Tooling/NUT UPS (APC Smart-UPS)]]

## Related

- [[Infrastructure/Ubiquity Dream Pro Max]] — Servers VLAN / addressing context
- [[Infrastructure/ClearML]] — Docker stack on the same host
- [[Infrastructure/Nginx]]
- [[Infrastructure/WireGuard]]
