# Energy Metering — HA Dashboard Setup

> How to get timestamped power data into Home Assistant and visualize it.

← [[Energy Metering - Overview & Recommendations]]

---

## Home Assistant Built-in Energy Dashboard

- Built into HA since **v2021.8**
- Located at: **Settings → Energy** (or the Energy tab in the sidebar)
- Shows:
  - Grid import/export
  - Solar production
  - Battery storage status
  - Per-device usage (individual circuits or smart plugs)
- Requires sensors with `device_class: energy` returning kWh
- If you only have a power (W) sensor, use the **Riemann Sum Integral** helper to convert it to energy (kWh)

### Compatible products (out of the box)
- **Refoss EM16** — native integration, all sensors auto-populate
- **IotaWatt** — native integration, deep data
- **SPAN Panel** — via HACS integration, all circuits appear as entities
- **Emporia Vue** — via HACS, 1-minute resolution
- **Shelly devices** — via Shelly integration, local

---

## Timestamped Data & Long-Term Storage

HA's built-in recorder stores data in SQLite by default — good for days/weeks but gets heavy long-term.

### Recommended stack for long-term timestamped data:
1. **InfluxDB** — time-series database, stores every reading with a timestamp
2. **Grafana** — connects to InfluxDB, build custom dashboards with arbitrary time ranges and granularity

### Setup flow:
- Install InfluxDB add-on in HA (via Supervisor)
- Configure HA to write energy sensors to InfluxDB
- Install Grafana add-on or run separately
- Build panels in Grafana querying InfluxDB

### Alternative: HA Long-Term Statistics
- HA natively compresses data into hourly stats after a few days
- Sufficient for month/year views on the Energy dashboard
- Not suitable if you need sub-minute granularity long-term

---

## Useful HA Dashboard Cards for Energy

| Card | Use |
|---|---|
| **Energy Dashboard** (built-in) | Overview of grid, solar, battery, devices |
| **Power Flow Card Plus** (HACS) | Live animated flow diagram — grid → home → solar |
| **Sankey Chart Card** (HACS) | Shows energy flows by category/room |
| **Mini Graph Card** (HACS) | Compact time-series graphs per circuit |
| **Apex Charts Card** (HACS) | Advanced charting, good for overlaying multiple circuits |

---

## Tips
- Wrap energy sensors in a **Utility Meter** helper (daily/monthly) for billing comparisons
- Use **peak/off-peak tariffs** in the Utility Meter if your utility charges time-of-use rates
- The Energy dashboard needs `state_class: total_increasing` on your kWh sensors — most integrations handle this automatically
