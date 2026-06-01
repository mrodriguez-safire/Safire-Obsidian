---
tags: [infrastructure, iam, onboarding, procedures]
status: active
last-updated: 2026-03-26
---

# Developer Access Provisioning

**Parent:** [[IAM Overview]]

---

## Overview

This document describes how to provision SSH and sudo access to the DGX Spark machines for new developers. Access is managed centrally via Samba AD — once a user is created, they can SSH to any domain-joined Spark with their credentials.

---

## Prerequisites

- Samba AD DC running on `dc1.corp.zephyr.internal` (10.1.16.20)
- Target machines enrolled via SSSD ([[02 - SSSD Client Enrollment]])
- Sudo policies configured in LDAP ([[03 - Sudo Policy Management]])

---
## Quick Reference

| Item | Value |
|------|-------|
| DC | dc1.corp.zephyr.internal (10.1.16.20) |
| Domain | corp.zephyr.internal |
| Base gidNumber (Domain Users) | 10000 |
| Sudo group | linux-admins (gidNumber 10001) |
| Starting uidNumber | 10001 (increment for each user) |

---

## Step 1 — Create the User Account

SSH to the DC and run:

```bash
sudo samba-tool user create <username> \
  --given-name=<FirstName> \
  --surname=<LastName> \
  --mail-address=<email>@safire.co \
  --login-shell=/bin/bash \
  --unix-home=/home/<username>
```

**Example:**
```bash
sudo samba-tool user create drush \
  --given-name=Darren \
  --surname=Rush \
  --mail-address=drush@safire.co \
  --login-shell=/bin/bash \
  --unix-home=/home/drush
```

You'll be prompted to set a password.

---

## Step 2 — Set POSIX Attributes

SSSD requires `uidNumber` and `gidNumber` to be set for Linux login to work.

```bash
sudo samba-tool user edit <username>
```

Add these lines to the LDIF:
```
uidNumber: <next-available-uid>
gidNumber: 10000
```

> **UID Tracking:** Keep a list of assigned UIDs to avoid collisions. Current assignments:
> - 10001: mrodriguez

---

## Step 3 — Add to Groups (Optional)

**For sudo access**, add the user to `linux-admins`:
```bash
sudo samba-tool group addmembers linux-admins <username>
```

**To verify group membership:**
```bash
sudo samba-tool group listmembers linux-admins
```

---

## Step 4 — Sync Authentik (Optional)

If using Authentik for SSO/MFA, sync the new user:

1. Go to Authentik UI: `http://10.1.16.20:9000`
2. Navigate to **Directory → Federation & Social login**
3. Click on **Samba AD**
4. Click **Sync**

The new user will appear in **Directory → Users**.

---

## Step 5 — Verify Access

**From any enrolled Spark**, verify the user resolves:
```bash
id <username>
```

Expected output:
```
uid=10002(jsmith) gid=10000(domain users) groups=10000(domain users),10001(linux-admins)
```

**Test SSH login** (from dev's machine):
```bash
ssh <username>@10.1.16.10
```

First login will automatically create the home directory.

**Test sudo** (if in linux-admins):
```bash
sudo whoami
# Should return: root
```

---

## Offboarding / Disabling Access

**Disable a user** (preserves account, blocks login):
```bash
sudo samba-tool user disable <username>
```

**Re-enable a user:**
```bash
sudo samba-tool user enable <username>
```

**Delete a user permanently:**
```bash
sudo samba-tool user delete <username>
```

**Remove from sudo group:**
```bash
sudo samba-tool group removemembers linux-admins <username>
```

---

## Troubleshooting

| Issue | Fix |
|-------|-----|
| `id <user>` returns nothing | Wait 1-2 min for SSSD cache, or run `sudo sss_cache -E` on the Spark |
| User can SSH but no sudo | Verify user is in `linux-admins` group and has `gidNumber` set |
| Home directory not created | Run `sudo pam-auth-update --enable mkhomedir` on the Spark |
| Password rejected | Reset with `sudo samba-tool user setpassword <username>` |

---

## Current Users

| Username | Full Name | uidNumber | Groups | Status |
|----------|-----------|-----------|--------|--------|
| mrodriguez | Mario Rodriguez | 10001 | linux-admins | Active |

---

**Related:** [[IAM Overview]] · [[02 - SSSD Client Enrollment]] · [[03 - Sudo Policy Management]] · [[04 - Authentik SSO Setup]]
