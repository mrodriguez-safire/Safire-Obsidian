# Energy Data Pipeline — CAISO & Database Research

**Date:** 2026-04-09
**Goal:** Evaluate the best approach for aggregating CAISO energy market data into a single central database that developers can query from one place, eliminating redundant external API calls.

---

## Decision

> **Use TimescaleDB + Python scripts. Defer Snowflake.**

Start lean with a self-hosted, local stack. Revisit Snowflake only when the scale and organizational complexity actually justify it.

---

## Problem Statement

Each developer on the team was independently pulling the same data from CAISO and other sources. The goal is a single aggregation hub — discover a dataset, pipe it in once, and let all devs pull from one place.

**Intended flow:** Discover source → build pipeline → lands in central DB → devs query locally.

---

## Options Evaluated

### Snowflake — Ruled Out (for now)

A cloud data warehouse built for multi-team analytics at scale. Decoupled storage and compute, proprietary SQL extensions, fully managed.

**Why ruled out:**

| Issue                     | Detail                                                             |
| ------------------------- | ------------------------------------------------------------------ |
| Cost                      | $400–$10,000+/yr before the use case is proven                     |
| No time-series primitives | No hypertables, chunking, or compression — must be hand-rolled     |
| Cold start latency        | 5–20 second warehouse resume on every session                      |
| Wrong scale               | Built for organizational complexity we don't have yet              |
| Vendor lock-in            | Proprietary SQL extensions make migration painful later            |
| One source                | A managed cloud warehouse is not justified by a single data source |

**When to revisit Snowflake:**
- 5+ sources requiring cross-schema joins
- Non-technical stakeholders needing self-serve analytics
- External data sharing with partners or clients
- Dataset exceeds ~500GB and elastic compute is needed

---

### TimescaleDB — Selected

PostgreSQL extension optimized for time-series workloads. Runs in Docker. Free and open source.

**Why it fits:**
- CAISO data is fundamentally time-series — `time_bucket()`, hypertables, and continuous aggregates are purpose-built for this
- Runs on local hardware — zero cloud cost
- Pure PostgreSQL — every query is portable, no vendor lock-in
- Millisecond query response, no spin-up delay
- Automatic compression policies cut storage ~90% on data older than 7 days
- Grafana has a native TimescaleDB / PostgreSQL data source plugin

---

### InfluxDB — Ruled Out

- Weak SQL support
- Poor join performance (energy analysis requires a lot of joins)
- High-cardinality issues at scale
- TimescaleDB outperforms it 3.4x–71x on complex queries per benchmarks

---

## Stack Design

```
CAISO OASIS API  (public, no auth required)
        ↓
Python fetcher + APScheduler
(fetch interval set via FETCH_INTERVAL_MINUTES env var)
        ↓
TimescaleDB  (Docker, port 5432)
 └── hypertable: caiso_lmp
 └── continuous aggregate: caiso_lmp_hourly
        ↓
Grafana  (Docker, port 3000)
 └── SQL explorer (Explore → Code mode)
 └── Time-series dashboards
        ↑
Remote machines on local network
 └── http://<host-ip>:3000
```

All services launch with a single `docker compose up -d`.

---

## Data Schema

```sql
CREATE TABLE caiso_lmp (
    time         TIMESTAMPTZ NOT NULL,
    node         TEXT        NOT NULL,
    lmp          DOUBLE PRECISION,   -- total LMP ($/MWh)
    energy       DOUBLE PRECISION,
    congestion   DOUBLE PRECISION,
    loss         DOUBLE PRECISION,
    market_type  TEXT                -- DAM or RTM
);
-- Converted to hypertable, partitioned by time
-- Compressed after 7 days (~90% storage reduction)
-- Continuous aggregate: caiso_lmp_hourly (auto-maintained)
```

---

## Key Implementation Details

**Markets fetched:**
- DAM (Day-Ahead Market) — hourly resolution, published the day prior
- RTM (Real-Time Market) — 5-minute intervals, ~15 min publication lag

**Nodes covered:**
- `TH_NP15_GEN-APND` — NorCal hub
- `TH_SP15_GEN-APND` — SoCal hub
- `TH_ZP26_GEN-APND` — Central hub

**Incremental loading:** Watermark table tracks last loaded timestamp per node/market. Each run only fetches new data — safe to run on any interval.

**Configurable interval:** Change `FETCH_INTERVAL_MINUTES` in `docker-compose.yml` and restart — no code changes needed.

**Remote access:** Grafana binds to all interfaces by default. Any machine on the LAN hits `http://<host-ip>:3000`. Set a static DHCP reservation in the router so the address never changes.

---

## Files Produced

| File | Purpose |
|---|---|
| `caiso_to_timescaledb.py` | Full ingestion pipeline — fetch, clean, upsert, watermark |
| `caiso_to_snowflake.py` | Snowflake version — shelved, kept for future reference |
| `docker-compose.yml` | TimescaleDB + Grafana + fetcher as a single stack |
| `README.md` | Setup guide, scheduling options, example dev queries |

---

## Next Steps

- [ ] Spin up Docker stack and run first fetch
- [ ] Confirm CAISO OASIS response format against `_clean_lmp()` column mapping
- [ ] Connect Grafana data source and verify SQL explorer works
- [ ] Set static DHCP reservation for host machine IP
- [ ] Add EIA or ERCOT as second source once CAISO pipeline is stable

---

## Related Notes

- [[Energy Metering - Overview & Recommendations]]
- [[ClearML]]
