# Netdata — DGX Sparks

Child **Netdata** agents on every DGX Spark stream metrics to a **parent** Netdata instance on the internal network. This note records how they are installed, configured, and maintained.

## Parent

| Role | Address |
|------|---------|
| Streaming parent | `10.1.16.20:19999` |

The parent must accept child connections using the **same API key** configured in each agent’s `stream.conf`. Key material belongs in a password manager or the parent’s own config — **do not** store the raw key in this vault.

## Agents (children)

| Host | SSH (see [[IAM Setup Session Log]]) | IP |
|------|-------------------------------------|-----|
| DGX Spark 1 | `safire1` | 10.1.16.10 |
| DGX Spark 2 | `srv-dgxs-02` | 10.1.16.11 |
| DGX Spark 3 | `srv-dgxs-03` | 10.1.16.12 |
| DGX Spark 4 | `srv-dgxs2-01` | 10.1.16.13 |

All agents run **Netdata 2.9.x** from the official **stable** repository (`repository.netdata.cloud`), aligned with Ubuntu 24.04 **noble** on **arm64**.

## Agent install (new Spark or rebuild)

Use the official one-line installer (non-interactive):

```bash
curl -fsSL https://get.netdata.cloud/kickstart.sh -o /tmp/netdata-kickstart.sh
chmod +x /tmp/netdata-kickstart.sh
sudo /tmp/netdata-kickstart.sh --non-interactive --dont-wait --stable-channel
```

This registers the Netdata apt repo, installs the agent and plugins, and enables **daily** updates via `/etc/cron.daily/netdata-updater`.

## Streaming config (`stream.conf`)

On each agent, the active file is:

`/etc/netdata/stream.conf`

Canonical copy on the admin workstation (for edits and redistribution):

`/opt/homebrew/etc/netdata/stream.conf`

Expected shape (values must match the **parent**’s allowed API key and destination):

```ini
[stream]
    enabled = yes
    destination = 10.1.16.20:19999
    api key = <same key as parent stream.conf>
```

After changing the file on a host:

```bash
sudo install -o root -g netdata -m 640 /path/to/stream.conf /etc/netdata/stream.conf
sudo systemctl restart netdata
systemctl is-active netdata
```

To push from a Mac (example):

```bash
scp /opt/homebrew/etc/netdata/stream.conf USER@SPARK_IP:/tmp/stream.conf
ssh USER@SPARK_IP 'sudo install -o root -g netdata -m 640 /tmp/stream.conf /etc/netdata/stream.conf && rm -f /tmp/stream.conf && sudo systemctl restart netdata'
```

## Operations

- **Service:** `netdata.service` (`systemctl status netdata`)
- **Local dashboard (debug):** `http://<spark-ip>:19999`
- **Version:** `netdata -v` or `curl -s http://127.0.0.1:19999/api/v1/info`
- **Connectivity to parent:** `nc -zv 10.1.16.20 19999` from a Spark

## Related

- Spark inventory and SSH aliases: [[IAM Setup Session Log]]
- SSO / proxy patterns for internal dashboards: [[04 - Authentik SSO Setup]]
- Planned broader logging/SIEM: [[05 - Audit Logging & Compliance]]
