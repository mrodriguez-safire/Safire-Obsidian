---
tags: [infrastructure]
---

# 02 — SSSD Client Enrollment

**Parent:** [[IAM Overview]]
**Previous:** [[01 - Samba 4 AD DC Setup]]
**Next:** [[03 - Sudo Policy Management]]

---

## Overview

Every Ubuntu client machine needs SSSD installed and joined to the Samba AD domain. Once enrolled, users in the domain can SSH into the machine and log in using their centrally managed credentials.

This process is the same for every client — it's highly scriptable with Ansible or a simple bash script.

---

## Prerequisites

- The Samba AD DC is running and reachable on the network ([[01 - Samba 4 AD DC Setup]])
- The client machine can resolve the domain DNS (see DNS step below)
- You have the domain Administrator password handy

---

## Step 1 — Set DNS to Point at the DC

On each client, configure DNS to use the Samba DC's IP.

For systems using `systemd-resolved`, edit `/etc/systemd/resolved.conf`:

```ini
[Resolve]
DNS=192.168.1.10
Domains=corp.safire.local
```

Then restart:
```bash
sudo systemctl restart systemd-resolved
```

Verify resolution works:
```bash
nslookup dc1.corp.safire.local
```

---

## Step 2 — Install Required Packages

```bash
sudo apt update
sudo apt install -y \
  sssd \
  sssd-tools \
  realmd \
  adcli \
  krb5-user \
  samba-common-bin \
  oddjob \
  oddjob-mkhomedir \
  packagekit
```

---

## Step 3 — Discover the Domain

```bash
realm discover corp.safire.local
```

You should see output describing the domain, including the type (`active-directory`) and required packages.

---

## Step 4 — Join the Domain

```bash
sudo realm join --user=Administrator corp.safire.local
```

You'll be prompted for the Administrator password. On success, there is no output — silence is good here.

Verify the join:
```bash
realm list
```

---

## Step 5 — Configure SSSD

`realm join` auto-generates `/etc/sssd/sssd.conf`. Open it and verify / adjust:

```bash
sudo nano /etc/sssd/sssd.conf
```

Recommended configuration:

```ini
[sssd]
domains = corp.safire.local
config_file_version = 2
services = nss, pam, sudo

[domain/corp.safire.local]
default_shell = /bin/bash
krb5_store_password_if_offline = True
cache_credentials = True
krb5_realm = CORP.SAFIRE.LOCAL
realmd_tags = manages-system joined-with-adcli
id_provider = ad
fallback_homedir = /home/%u
ad_domain = corp.safire.local
use_fully_qualified_names = False
ldap_id_mapping = False
access_provider = ad
```

> **`use_fully_qualified_names = False`** — Lets users log in as `jsmith` instead of `jsmith@corp.safire.local`. Recommended for usability.
> **`ldap_id_mapping = False`** — Uses the POSIX UID/GID attributes you set in Samba rather than auto-generating them. Required for consistent IDs across machines.

Set correct permissions on the config file:
```bash
sudo chmod 600 /etc/sssd/sssd.conf
```

Restart SSSD:
```bash
sudo systemctl restart sssd
sudo systemctl enable sssd
```

---

## Step 6 — Enable Automatic Home Directory Creation

When a domain user logs in for the first time, their home directory needs to be created automatically.

```bash
sudo pam-auth-update --enable mkhomedir
```

Or manually add to `/etc/pam.d/common-session`:
```
session optional pam_mkhomedir.so skel=/etc/skel umask=077
```

---

## Step 7 — Allow Domain Users to Log In

By default, `realm join` may restrict login to specific groups. Check:

```bash
realm list
```

If you see `permitted-groups` listed, either add a group:
```bash
sudo realm permit -g 'linux-admins@corp.safire.local'
```

Or permit all domain users:
```bash
sudo realm permit --all
```

---

## Step 8 — Verify Login Works

Test that a domain user resolves correctly:
```bash
id jsmith
```

Expected output:
```
uid=10001(jsmith) gid=10000(domain users) groups=10000(domain users)
```

Test SSH login from another machine:
```bash
ssh jsmith@<client-hostname>
```

---

## Automating Enrollment Across All Machines

For 10–50 machines, a simple Ansible playbook is the right approach. The tasks map directly to the steps above:

1. Set DNS
2. `apt install` packages
3. `realm join`
4. Template out `sssd.conf`
5. `pam-auth-update --enable mkhomedir`
6. `realm permit --all`

Keep the Administrator password in Ansible Vault, not plaintext.

---

## Troubleshooting

| Issue | Fix |
|---|---|
| `realm join` fails with "No such object" | Check DNS is resolving the domain correctly |
| `id jsmith` returns no result | Restart SSSD: `systemctl restart sssd` |
| Login works but no home directory | Re-run `pam-auth-update --enable mkhomedir` |
| Kerberos clock skew error | Sync NTP: `sudo timedatectl set-ntp true` |
| User must type `jsmith@corp.safire.local` | Set `use_fully_qualified_names = False` in sssd.conf |

---

**Next:** [[03 - Sudo Policy Management]]
