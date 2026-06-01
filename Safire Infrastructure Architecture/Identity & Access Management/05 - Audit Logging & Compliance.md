---
tags: [infrastructure]
---

# 05 — Audit Logging & Compliance

**Parent:** [[IAM Overview]]
**Previous:** [[04 - Authentik SSO Setup]]

---

## Overview

For formal compliance (SOC2, ISO 27001, etc.), you need tamper-evident, centrally collected audit logs that capture:

- All login attempts (successful and failed)
- All sudo usage
- All privilege escalations
- User and group changes on the DC
- Authentication events from Authentik (SSO logins, MFA events)

This is achieved by combining `auditd` on every machine with `rsyslog` shipping logs to a central aggregator. Wazuh is the recommended SIEM for this stack — it's open source, runs on-prem, and has built-in compliance rulesets for SOC2 and ISO 27001.

---

## Architecture

```
Each Ubuntu client / DC
  └── auditd — captures kernel-level events (logins, sudo, file access)
  └── PAM logging — captures auth events
  └── rsyslog — ships logs to central server

Authentik
  └── Built-in event log (Events → Logs in UI)
  └── Can forward via syslog to central server

Central log server (can be same VM as Authentik or separate)
  └── Wazuh SIEM — aggregates, indexes, alerts
  └── Graylog (alternative) — if you prefer a log-search-focused tool
```

---

## Part 1 — Configure auditd on Every Machine

### Install auditd

```bash
sudo apt install -y auditd audispd-plugins
sudo systemctl enable auditd
sudo systemctl start auditd
```

### Configure Audit Rules

Edit `/etc/audit/rules.d/audit.rules`:

```bash
sudo nano /etc/audit/rules.d/audit.rules
```

Add the following ruleset:

```
# Delete all existing rules
-D

# Set buffer size (increase if you see lost events)
-b 8192

# Make the configuration immutable (requires reboot to change)
# Uncomment when rules are finalized
# -e 2

# Log all authentication events
-w /etc/pam.d/ -p wa -k pam_changes
-w /etc/passwd -p wa -k user_changes
-w /etc/group -p wa -k group_changes
-w /etc/shadow -p wa -k shadow_changes
-w /etc/sudoers -p wa -k sudoers_changes
-w /etc/sudoers.d/ -p wa -k sudoers_changes

# Log sudo usage
-a always,exit -F arch=b64 -S execve -F path=/usr/bin/sudo -k sudo_usage
-a always,exit -F arch=b32 -S execve -F path=/usr/bin/sudo -k sudo_usage

# Log SSH
-w /etc/ssh/sshd_config -p wa -k sshd_config

# Log privilege escalation
-a always,exit -F arch=b64 -S setuid -k privilege_escalation
-a always,exit -F arch=b32 -S setuid -k privilege_escalation

# Log user login/logout
-w /var/log/wtmp -p wa -k login_logout
-w /var/log/btmp -p wa -k failed_logins
-w /var/run/utmp -p wa -k login_logout

# Log cron changes
-w /etc/cron.d/ -p wa -k cron_changes
-w /var/spool/cron/ -p wa -k cron_changes
```

Load the new rules:
```bash
sudo augenrules --load
sudo systemctl restart auditd
```

Verify rules are active:
```bash
sudo auditctl -l
```

---

## Part 2 — Configure rsyslog to Forward Logs

On **each client machine and the DC**, configure rsyslog to ship logs to your central server.

Edit `/etc/rsyslog.conf` or create `/etc/rsyslog.d/99-central.conf`:

```bash
sudo nano /etc/rsyslog.d/99-central.conf
```

```
# Forward all logs to central syslog server (TCP for reliability)
*.* @@192.168.1.20:514
```

> Replace `192.168.1.20` with your central log server IP.
> Use `@@` for TCP (recommended), `@` for UDP.

Restart rsyslog:
```bash
sudo systemctl restart rsyslog
```

### Forward auditd Events via rsyslog

Edit `/etc/audisp/plugins.d/syslog.conf`:
```
active = yes
direction = out
path = builtin_syslog
type = builtin
args = LOG_INFO
format = string
```

Restart auditd:
```bash
sudo systemctl restart auditd
```

---

## Part 3 — Install Wazuh SIEM (Central Server)

Wazuh is the recommended open source SIEM. It has agents that run on each monitored machine and a central manager that aggregates everything.

### Install Wazuh Manager (on your central server)

```bash
curl -sO https://packages.wazuh.com/4.x/wazuh-install.sh
sudo bash wazuh-install.sh -a
```

This installs the Wazuh Manager, Indexer (OpenSearch), and Dashboard in one shot.

Access the dashboard at:
```
https://<central-server-ip>
```

Default credentials are printed at the end of the install script.

### Install Wazuh Agent on Each Machine

On each Ubuntu client and the DC:

```bash
curl -sO https://packages.wazuh.com/4.x/wazuh-agent_4.x.x_amd64.deb
sudo dpkg -i wazuh-agent_4.x.x_amd64.deb
```

Configure the agent to point to your manager:
```bash
sudo nano /var/ossec/etc/ossec.conf
```

Find the `<server>` block and set:
```xml
<address>192.168.1.20</address>
```

Start and enable the agent:
```bash
sudo systemctl enable wazuh-agent
sudo systemctl start wazuh-agent
```

Register the agent with the manager (on the manager):
```bash
sudo /var/ossec/bin/manage_agents
```

---

## Part 4 — Samba DC Audit Logging

Enable object-level audit logging on the Samba DC to capture user and group changes:

Add to `/etc/samba/smb.conf` under `[global]`:

```ini
# Audit logging
log level = 1 auth_audit:3 auth_json_audit:3
log file = /var/log/samba/log.%m
max log size = 5000
```

Restart Samba:
```bash
sudo systemctl restart samba-ad-dc
```

Logs will appear in `/var/log/samba/`. Ensure rsyslog is also shipping these.

---

## Part 5 — Authentik Audit Events

Authentik logs all auth events natively. To export them:

1. In the Authentik UI, go to **Events → Logs** — all SSO logins, MFA events, and admin actions are here
2. To forward to your SIEM, go to **Events → Notification Transports** and create a **Webhook** transport pointing to your Wazuh or Graylog HTTP input

---

## Compliance Checklist

Use this checklist for SOC2 / ISO 27001 audit prep:

- [ ] `auditd` running and rules loaded on all machines
- [ ] `rsyslog` forwarding to central server from all machines
- [ ] Wazuh agents deployed and checking in on all machines
- [ ] Samba DC audit logging enabled
- [ ] Authentik event log reviewed and webhook configured
- [ ] Failed login alerts configured in Wazuh
- [ ] Sudo usage alerts configured in Wazuh
- [ ] Log retention policy set (90 days minimum for SOC2, 1 year for ISO 27001)
- [ ] Central log server itself is monitored and backed up
- [ ] Clock sync (NTP) verified on all machines — required for log correlation

---

## Useful Commands

```bash
# Search audit log for sudo usage
sudo ausearch -k sudo_usage

# Search for failed logins
sudo ausearch -k failed_logins

# Search for user changes
sudo ausearch -k user_changes

# Real-time audit event stream
sudo tail -f /var/log/audit/audit.log

# View Wazuh agent status
sudo systemctl status wazuh-agent

# Check Wazuh agent connection
sudo /var/ossec/bin/agent_control -l
```

---

## Troubleshooting

| Issue | Fix |
|---|---|
| auditd not capturing events | Run `auditctl -l` to verify rules loaded; check `auditd` service status |
| Logs not reaching central server | Check firewall rules on port 514; verify rsyslog config |
| Wazuh agent not connecting | Verify manager IP in `ossec.conf`; check port 1514 is open |
| Samba audit logs empty | Confirm `log level = 1 auth_audit:3` is under `[global]` in smb.conf |
| Clock skew in log correlation | Run `sudo timedatectl set-ntp true` on all machines |

---

**Back to:** [[IAM Overview]]
