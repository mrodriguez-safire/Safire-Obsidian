---
tags: [infrastructure]
---

# 03 — Sudo Policy Management

**Parent:** [[IAM Overview]]
**Previous:** [[02 - SSSD Client Enrollment]]
**Next:** [[04 - Authentik SSO Setup]]

---

## Overview

Rather than managing `/etc/sudoers` on every machine individually, sudo rules are stored centrally in the Samba LDAP directory. SSSD reads these rules at login time, so changes to sudo policy propagate to all machines automatically — no need to touch each box.

---

## How It Works

1. Sudo rules are stored as LDAP objects under an `ou=sudoers` container in the domain
2. SSSD is configured with `sudo` in its services list — it queries LDAP for applicable rules
3. When a user runs `sudo`, PAM checks the centrally stored rules rather than the local `/etc/sudoers`

---

## Step 1 — Create the sudoers OU in LDAP

On the Samba DC, create an Organizational Unit to hold sudo rules:

```bash
sudo samba-tool ou create "OU=sudoers,DC=corp,DC=safire,DC=local"
```

Verify it exists:
```bash
sudo ldbsearch -H /var/lib/samba/private/sam.ldb \
  -b "ou=sudoers,dc=corp,dc=safire,dc=local" "(objectClass=*)"
```

---

## Step 2 — Add the Sudo Schema to Samba

Samba doesn't include the sudo LDAP schema by default. Add it:

```bash
sudo ldbadd -H /var/lib/samba/private/sam.ldb \
  /usr/share/doc/sudo-ldap/schema.ActiveDirectory
```

> If that path doesn't exist, install `sudo-ldap`:
> ```bash
> sudo apt install sudo-ldap
> ```

---

## Step 3 — Create a Sudo Rule

Sudo rules in LDAP are `sudoRole` objects. Create an LDIF file for the rule:

**Example: Give the `linux-admins` group full sudo on all machines**

Create `/tmp/sudo-admins.ldif`:
```ldif
dn: cn=linux-admins-sudo,ou=sudoers,dc=corp,dc=safire,dc=local
objectClass: top
objectClass: sudoRole
cn: linux-admins-sudo
sudoUser: %linux-admins
sudoHost: ALL
sudoCommand: ALL
sudoOption: !authenticate
description: Full sudo access for linux-admins group
```

**Example: Give a specific user sudo for a specific command only**

Create `/tmp/sudo-restricted.ldif`:
```ldif
dn: cn=jsmith-restart-nginx,ou=sudoers,dc=corp,dc=safire,dc=local
objectClass: top
objectClass: sudoRole
cn: jsmith-restart-nginx
sudoUser: jsmith
sudoHost: ALL
sudoCommand: /usr/bin/systemctl restart nginx
description: Allow jsmith to restart nginx only
```

Apply the rule:
```bash
sudo ldbadd -H /var/lib/samba/private/sam.ldb /tmp/sudo-admins.ldif
```

---

## Step 4 — Configure SSSD for Sudo

On **each client machine**, ensure `sssd.conf` includes sudo in services and has sudo provider configured:

```ini
[sssd]
services = nss, pam, sudo      # sudo must be listed here
...

[domain/corp.safire.local]
...
sudo_provider = ad
ldap_sudo_search_base = ou=sudoers,dc=corp,dc=safire,dc=local
```

Restart SSSD:
```bash
sudo systemctl restart sssd
```

---

## Step 5 — Configure /etc/nsswitch.conf

Ensure the sudoers line includes `sss`:

```bash
sudo grep sudoers /etc/nsswitch.conf
```

It should read:
```
sudoers:    files sss
```

If not, edit `/etc/nsswitch.conf` and add `sss` after `files`.

---

## Step 6 — Verify Sudo Rules Are Being Read

On a client machine, as a domain user who should have sudo access:

```bash
sudo -l
```

You should see the rules pulled from LDAP listed.

Force SSSD to refresh its sudo cache:
```bash
sudo sss_cache -G
sudo systemctl restart sssd
```

---

## Sudo Rule Reference

| LDIF Attribute | Description |
|---|---|
| `sudoUser` | Username or `%groupname` for a group |
| `sudoHost` | Hostname or `ALL` for all machines |
| `sudoCommand` | Full path to command, or `ALL` |
| `sudoOption: !authenticate` | No password required |
| `sudoOption: authenticate` | Password required (default) |
| `sudoRunAsUser` | User to run the command as |
| `sudoNotBefore` / `sudoNotAfter` | Time-limited sudo access |

---

## Managing Rules Going Forward

| Task | Approach |
|---|---|
| Add a new rule | Create LDIF, run `ldbadd` on the DC |
| Modify a rule | Edit via `ldbmodify` or `samba-tool` |
| List all rules | `ldbsearch -H /var/lib/samba/private/sam.ldb -b "ou=sudoers,..."` |
| Remove a rule | `ldbdel -H /var/lib/samba/private/sam.ldb "cn=rulename,ou=sudoers,..."` |

---

## Troubleshooting

| Issue | Fix |
|---|---|
| `sudo -l` shows no LDAP rules | Check `sssd.conf` has `sudo` in services and correct search base |
| Rules not updating | Run `sss_cache -G && systemctl restart sssd` |
| `sudoers` not in nsswitch | Add `sss` to the sudoers line in `/etc/nsswitch.conf` |
| Permission denied even with rule | Check `sudoUser` matches exactly — groups need `%` prefix |

---

**Next:** [[04 - Authentik SSO Setup]]
