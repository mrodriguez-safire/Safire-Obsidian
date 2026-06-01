---
tags: [infrastructure, iam, samba, sssd, active-directory, lam, in-progress, session-log]
status: in-progress
last-updated: 2026-03-27
author: Mario Rodriguez
ai-handoff: true
---

# IAM Setup Session Log

**Parent:** [[IAM Overview]]
**Session Dates:** 2026-03-26, 2026-03-27
**Performed by:** Mario Rodriguez + Claude (Cowork session)

> [!NOTE] CURRENT STATUS
> Steps 1–3 are **COMPLETE**. Step 4: **LAM** is deployed for **admin** SSH key management (working). **Chosen approach for dev self-service:** **Option B** — developers manage keys in **Authentik** (SSO); a **sync job** copies `user.attributes.sshPublicKey` into Samba AD so SSSD/`sss_ssh_authorizedkeys` on all Sparks stay unchanged. Sync script lives in `Scripts/authentik-samba-ssh-sync/` (see README there). **Remaining:** deploy that script on the DC on a schedule (or webhook), ensure Authentik user profile exposes `sshPublicKey`, and store API/LDAP secrets outside the vault. Step 5 (audit logging) not yet started.

---

## Environment Reference

### Infrastructure

| Machine | Hostname | IP | OS | Role |
|---|---|---|---|---|
| Ubuntu Server | dc1.corp.zephyr.internal | 10.1.16.20 | Ubuntu 24.04 LTS | Samba AD DC + all Docker services |
| DGX Spark 1 | safire1 | 10.1.16.10 | Ubuntu 24.04 ARM64 | DGX Spark (Grace CPU) |
| DGX Spark 2 | spark-3beb | 10.1.16.11 | Ubuntu 24.04 ARM64 | DGX Spark |
| DGX Spark 3 | spark-45f9 | 10.1.16.12 | Ubuntu 24.04 ARM64 | DGX Spark |
| DGX Spark 4 | spark-f838 | 10.1.16.13 | Ubuntu 24.04 ARM64 | DGX Spark |
| Router/DNS | Ubiquiti Dream Pro Max | 10.1.16.1 (approx) | UniFi OS | Network DNS + DHCP |

> A 5th DGX Spark is coming — enroll it using the SSSD checklist in Step 2.

### Active Directory

| Setting | Value |
|---|---|
| Domain | corp.zephyr.internal |
| Realm | CORP.ZEPHYR.INTERNAL |
| NetBIOS | CORP |
| DC Hostname | dc1.corp.zephyr.internal |
| DC IP | 10.1.16.20 |
| Domain SID | S-1-5-21-1493614403-2171675298-3223596476 |
| Admin Account | Administrator |
| Admin Password | SafireAdmin2024! |
| Primary Interface | eno1 |

### Users & Groups

| Name | Username | Email | uidNumber | gidNumber | Groups |
|---|---|---|---|---|---|
| Mario Rodriguez | mrodriguez | mrodriguez@safire.co | 10001 | 10000 | linux-admins |
| Drush User | drush | — | 10002 | 10000 | linux-admins |

| Group | gidNumber | Members |
|---|---|---|
| Domain Users | 10000 | (all domain users) |
| linux-admins | 10001 | mrodriguez, drush |

### LDAP Structure

```
DC=corp,DC=zephyr,DC=internal
  ├── CN=Users
  │   ├── CN=Administrator
  │   ├── CN=Mario Rodriguez (mrodriguez) ← has sshPublicKey + ldapPublicKey objectClass
  │   ├── CN=Drush User (drush) ← ldapPublicKey objectClass; sshPublicKey must be set for Spark login
  │   └── CN=linux-admins
  └── OU=sudoers
      ├── CN=linux-admins-sudo   ← sudo rule for linux-admins group
      └── CN=mrodriguez-sudo     ← direct sudo rule for mrodriguez
```

---

## Step 1 — Samba 4 AD DC Setup ✅ COMPLETE

### What Was Done
- Disabled `systemd-resolved` stub listener on the DC server (not full disable — just the stub)
- Locked `/etc/resolv.conf` to point at `10.1.16.20` itself
- Set hostname to `dc1.corp.zephyr.internal`
- Installed samba, krb5-config, winbind, smbclient, ldb-tools, krb5-user
- Provisioned the AD domain
- Configured DNS forwarder to `8.8.8.8` (see gotcha below)
- Bound Samba to only `eno1` interface to prevent Docker bridges appearing in DNS

### Key Commands
```bash
# Provision the domain
sudo samba-tool domain provision \
  --use-rfc2307 \
  --realm=CORP.ZEPHYR.INTERNAL \
  --domain=CORP \
  --server-role=dc \
  --dns-backend=SAMBA_INTERNAL \
  --adminpass='<your-admin-password>'

# Copy Kerberos config
sudo cp /var/lib/samba/private/krb5.conf /etc/krb5.conf
```

### Gotchas Encountered

**1. DNS forwarder pointed at itself**
Samba provisioning auto-set `dns forwarder = 10.1.16.20` (itself), causing a loop for external DNS. Fixed by changing to `8.8.8.8` in `/etc/samba/smb.conf` under `[global]`.

**2. Docker bridge IPs in DNS**
Samba was registering all network interfaces including Docker bridges (`172.x.x.x`) and WireGuard (`10.42.42.x`) in DNS for `dc1.corp.zephyr.internal`. Fixed by adding to `smb.conf [global]`:
```ini
interfaces = lo eno1
bind interfaces only = yes
```

**3. `resolv.conf` locked during apt installs**
Because `/etc/resolv.conf` was locked to `10.1.16.20` (before Samba was running), `apt` couldn't resolve external hostnames. Pattern for future installs:
```bash
sudo chattr -i /etc/resolv.conf
# temporarily point at 8.8.8.8
# ... run apt install ...
# restore to 10.1.16.20 and re-lock
sudo chattr +i /etc/resolv.conf
```
After Samba DNS forwarder is configured, this is no longer needed — Samba forwards external queries to `8.8.8.8` automatically.

**4. Don't install `sudo-ldap` package**
`sudo-ldap` replaces the `sudo` package entirely and Ubuntu refuses to remove `sudo` without a root password. Instead, extract just the schema file from the `.deb` without installing it (see Step 3).

### Verification
```bash
host -t SRV _kerberos._udp.corp.zephyr.internal  # should return dc1.corp.zephyr.internal:88
host -t SRV _ldap._tcp.corp.zephyr.internal       # should return dc1.corp.zephyr.internal:389
kinit administrator@CORP.ZEPHYR.INTERNAL
klist
sudo samba-tool user list
```

---

## Step 2 — SSSD Client Enrollment ✅ COMPLETE

### What Was Done
- Confirmed all Sparks are Ubuntu 24.04 ARM64 (Grace CPU architecture)
- Configured `systemd-resolved` on each Spark to route `corp.zephyr.internal` queries to `10.1.16.20`
- Enrolled all 4 Sparks into the domain using `realm join`
- Configured SSSD on each Spark
- Enabled auto home directory creation
- Installed `libsss-sudo` (ARM64 specific — not installed by default)

### DNS Routing on Each Spark
The Ubiquiti has `corp.zephyr.internal` as an A record (not a conditional forwarder), so it only resolves the root name. Each Spark needs its own DNS routing config:
```bash
sudo mkdir -p /etc/systemd/resolved.conf.d
sudo tee /etc/systemd/resolved.conf.d/corp-zephyr.conf > /dev/null <<EOF
[Resolve]
DNS=10.1.16.20
Domains=~corp.zephyr.internal
EOF
sudo systemctl restart systemd-resolved
```

### sssd.conf (FINAL WORKING VERSION)
```ini
[sssd]
domains = corp.zephyr.internal
config_file_version = 2
services = nss, pam, sudo, ssh

[domain/corp.zephyr.internal]
default_shell = /bin/bash
krb5_store_password_if_offline = True
cache_credentials = True
krb5_realm = CORP.ZEPHYR.INTERNAL
realmd_tags = manages-system joined-with-adcli
id_provider = ad
fallback_homedir = /home/%u
ad_domain = corp.zephyr.internal
use_fully_qualified_names = False
ldap_id_mapping = False
access_provider = ad

sudo_provider = ad
ldap_sudo_search_base = ou=sudoers,dc=corp,dc=zephyr,dc=internal
krb5_canonicalize = false
ldap_sasl_canonicalize = false
ldap_user_ssh_public_key = sshPublicKey
```

### /etc/nsswitch.conf sudoers line (required)
```
sudoers: files sss
```

### /etc/ldap/ldap.conf (required fix)
```
SASL_NOCANON on
```

### /etc/krb5.conf (append this if missing)
```ini
[realms]
    CORP.ZEPHYR.INTERNAL = {
        kdc = dc1.corp.zephyr.internal
        admin_server = dc1.corp.zephyr.internal
        default_domain = corp.zephyr.internal
    }

[domain_realm]
    .corp.zephyr.internal = CORP.ZEPHYR.INTERNAL
    corp.zephyr.internal = CORP.ZEPHYR.INTERNAL
```

### Gotchas Encountered

**1. `libsss-sudo` not installed on ARM64**
The first `sudo -l` attempt failed with: `unable to load /usr/lib/aarch64-linux-gnu/libsss_sudo.so`. Fix:
```bash
sudo apt install -y libsss-sudo
```

**2. SSSD cache needs full wipe to pick up new group GIDs**
`sudo sss_cache -E` is not always sufficient. Full wipe required:
```bash
sudo systemctl stop sssd
sudo rm -f /var/lib/sss/db/*
sudo systemctl start sssd
```

**3. Group GIDs must be set for SSSD to resolve group memberships**
With `ldap_id_mapping = False`, SSSD silently ignores any AD group that doesn't have a `gidNumber` POSIX attribute.

### Enrolling Future Sparks (Checklist)
1. Add DNS routing config (systemd-resolved, see above)
2. `sudo apt install -y sssd sssd-tools realmd adcli krb5-user samba-common-bin oddjob oddjob-mkhomedir packagekit libsss-sudo`
3. `sudo realm join --user=Administrator corp.zephyr.internal`
4. Write sssd.conf (see above — include `krb5_canonicalize = false`, `ldap_sasl_canonicalize = false`, `ldap_user_ssh_public_key = sshPublicKey`)
5. Add `sudoers: files sss` to `/etc/nsswitch.conf`
6. Add `SASL_NOCANON on` to `/etc/ldap/ldap.conf`
7. Append realm config to `/etc/krb5.conf` (see above)
8. `sudo pam-auth-update --enable mkhomedir`
9. `sudo realm permit --all`
10. Add `AuthorizedKeysCommand` to sshd_config (see Step 3b)

---

## Step 3 — Sudo Policy Management ✅ COMPLETE

### What Was Done
- Extracted `schema.ActiveDirectory` from `sudo-ldap` deb without installing the package
- Added sudo LDAP attribute schema to Samba (sudoUser, sudoHost, sudoCommand, etc.)
- Manually created and added `sudoRole` classSchema entry
- Added `possSuperiors: organizationalUnit` to sudoRole class
- Created `ou=sudoers` organizational unit
- Created `linux-admins-sudo` sudo rule (group-based)
- Created `mrodriguez-sudo` sudo rule (direct user)
- Fixed ACL on `ou=sudoers` to allow Authenticated Users to read sudo rules
- Fixed SSSD GSSAPI/Kerberos canonicalization issues

### Root Causes of Original Blocker (SOLVED)

**1. Anonymous LDAP blocked** — Samba requires authentication to read sudoers OU. SSSD must use GSSAPI.

**2. GSSAPI hostname canonicalization failing** — SSSD/LDAP was trying to canonicalize hostnames via reverse DNS, which returned wrong results. Fixed by:
- Adding `SASL_NOCANON on` to `/etc/ldap/ldap.conf`
- Adding `krb5_canonicalize = false` and `ldap_sasl_canonicalize = false` to sssd.conf

**3. Missing realm config in krb5.conf** — The default krb5.conf only had `default_realm` but no `[realms]` section for `CORP.ZEPHYR.INTERNAL`.

**4. ACL on sudoers OU** — Machine accounts couldn't read sudo attributes. Fixed by granting read ACL to Authenticated Users:
```bash
sudo samba-tool dsacl set \
  --objectdn='OU=sudoers,DC=corp,DC=zephyr,DC=internal' \
  --sddl='(A;CI;LCRPLORC;;;AU)'
```

### LDAP Sudo Rules in Place
```
cn=linux-admins-sudo,ou=sudoers,dc=corp,dc=zephyr,dc=internal
  sudoUser: %linux-admins
  sudoHost: ALL
  sudoCommand: ALL
  sudoOption: !authenticate

cn=mrodriguez-sudo,ou=sudoers,dc=corp,dc=zephyr,dc=internal
  sudoUser: mrodriguez
  sudoHost: ALL
  sudoCommand: ALL
  sudoOption: !authenticate
```

### Verification
```bash
# On any Spark:
sudo -l -U mrodriguez
# Should show: (root) NOPASSWD: ALL
```

---

## Step 3b — SSH Key Authentication via LDAP ✅ COMPLETE

### What Was Done
- Added `sshPublicKey` attribute schema to Samba
- Added `ldapPublicKey` auxiliary objectClass to Samba
- Configured SSSD to fetch SSH keys (`ldap_user_ssh_public_key = sshPublicKey`)
- Configured sshd on all 4 Sparks to use SSSD for authorized keys lookup
- Added mrodriguez's SSH public key to LDAP via LAM (confirmed working)

### Schema Added to Samba (DC)

**sshPublicKey attribute:**
```ldif
dn: CN=sshPublicKey,CN=Schema,CN=Configuration,DC=corp,DC=zephyr,DC=internal
objectClass: top
objectClass: attributeSchema
cn: sshPublicKey
attributeID: 1.3.6.1.4.1.24552.500.1.1.1.13
attributeSyntax: 2.5.5.10
isSingleValued: FALSE
lDAPDisplayName: sshPublicKey
name: sshPublicKey
oMSyntax: 4
searchFlags: 8
```

**ldapPublicKey objectClass:**
```ldif
dn: CN=ldapPublicKey,CN=Schema,CN=Configuration,DC=corp,DC=zephyr,DC=internal
objectClass: top
objectClass: classSchema
cn: ldapPublicKey
governsID: 1.3.6.1.4.1.24552.500.1.1.2.0
instanceType: 4
lDAPDisplayName: ldapPublicKey
name: ldapPublicKey
objectClassCategory: 3
subClassOf: top
systemOnly: FALSE
mayContain: sshPublicKey
```

### SSHD Configuration (Each Spark)
Add to `/etc/ssh/sshd_config`:
```
AuthorizedKeysCommand /usr/bin/sss_ssh_authorizedkeys
AuthorizedKeysCommandUser nobody
```

Then: `sudo systemctl restart ssh`

### Adding SSH Key to a User (Manual / CLI method)
```bash
# On the DC — first add the objectClass (one time per user):
sudo ldbmodify -H /var/lib/samba/private/sam.ldb << 'EOF'
dn: CN=Mario Rodriguez,CN=Users,DC=corp,DC=zephyr,DC=internal
changetype: modify
add: objectClass
objectClass: ldapPublicKey
EOF

# Then add the SSH key:
sudo ldbmodify -H /var/lib/samba/private/sam.ldb << 'EOF'
dn: CN=Mario Rodriguez,CN=Users,DC=corp,DC=zephyr,DC=internal
changetype: modify
add: sshPublicKey
sshPublicKey: ssh-ed25519 AAAAC3Nza... user@host
EOF
```

> SSH keys can also be added/managed via LAM (see Step 4) — the admin UI is much easier.

### End-to-End Verification (CONFIRMED WORKING)
```bash
# On any Spark — should output the public key:
sudo sss_ssh_authorizedkeys mrodriguez
# Returns: ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIISvNiafxnka07awZ049SP4kjgeQzSYg6ob11g/UUgGz safire@Mac
```

### Lesson learned — pubkey always fails → password prompt (`drush`, 2026-03-27)

**Symptom:** SSH to all Sparks kept asking for a password even when the client used `ssh -i ~/.ssh/<keyfile>` or the agent. `ssh -o BatchMode=yes` failed with `Permission denied (publickey,password)`.

**Why `ssh -i` did not help:** Sparks use **`AuthorizedKeysCommand /usr/bin/sss_ssh_authorizedkeys`**. The server only accepts a client key if it **matches a key returned from the directory** for that login name. Choosing a key on the client does not add it to the server — it must exist in Samba AD as **`sshPublicKey`** for that user (and SSSD must expose it).

**What was wrong:** Domain user **`drush`** (`CN=Drush User,CN=Users,DC=corp,DC=zephyr,DC=internal`) already had the **`ldapPublicKey`** objectClass, but **`sshPublicKey` was not populated**. On every Spark, `sudo sss_ssh_authorizedkeys drush` returned **no output**, so public-key authentication could not succeed and OpenSSH fell back to password.

**Fix applied:**
1. On the DC — add the real public key line with `ldbmodify` against `/var/lib/samba/private/sam.ldb` (same pattern as “Adding SSH Key to a User” above; use `replace: sshPublicKey` if the attribute already exists).
2. On **each Spark** — refresh the cache: `sudo sss_cache -u drush`, then confirm `sudo sss_ssh_authorizedkeys drush` prints the key.

**Verification:**
```bash
# After directory change, on each Spark (or via SSH as an admin):
sudo sss_cache -u drush
sudo sss_ssh_authorizedkeys drush

# Quick pubkey-only test from a machine that has the *matching private key*:
ssh -o BatchMode=yes -i /path/to/private_key drush@10.1.16.10
```

**Takeaway for new users:** Adding **`ldapPublicKey`** alone is not enough — **`sshPublicKey` must contain at least one key** (LAM, LDB, or Authentik→Samba sync). Until `sudo sss_ssh_authorizedkeys <user>` returns lines, key login will never work.

> **Typo trap:** the installed binary is **`sss_ssh_authorizedkeys`** at **`/usr/bin/sss_ssh_authorizedkeys`** (three leading **`s`** characters, not `t`).

---

## Step 4 — SSH Key Self-Service Web UI ⚠️ MOSTLY COMPLETE

### Approach Change: Authentik → LAM

Authentik was originally chosen for the self-service SSH key portal but was abandoned due to intractable Docker networking issues with its LDAP Outpost (couldn't reach the Authentik API from inside the container network, port conflicts with Samba on 389/636).

**Replacement: LDAP Account Manager (LAM)** — a lightweight PHP web UI that talks directly to Samba's LDAP. Much simpler architecture, no outpost/proxy layer needed.

---

### 4a — LAM Admin UI ✅ COMPLETE

LAM is deployed as a Docker container on the DC and is the primary tool for admins to manage SSH keys for all users.

#### Docker Compose (`/opt/lam/docker-compose.yml`)
```yaml
services:
  lam:
    image: ldapaccountmanager/lam:stable
    container_name: lam
    environment:
      - LAM_SKIP_PRECONFIGURE=false
      - LDAP_SERVER=ldap://10.1.16.20
      - LDAP_BASE_DN=DC=corp,DC=zephyr,DC=internal
      - LDAP_ADMIN_DN=CN=Administrator,CN=Users,DC=corp,DC=zephyr,DC=internal
      - LDAP_ADMIN_PASSWORD=SafireAdmin2024!
      - LAM_LANG=en_US
      - LAM_PASSWORD=SafireAdmin2024!
    ports:
      - "8181:80"
    restart: unless-stopped
```

#### Access
- **Admin UI:** `http://10.1.16.20:8181/lam`  
  Login: `CN=Administrator,CN=Users,DC=corp,DC=zephyr,DC=internal` / `SafireAdmin2024!`
- **Config Panel:** `http://10.1.16.20:8181/lam/templates/config/confmain.php`  
  Password: `SafireAdmin2024!`

#### LAM Module Configuration (required for Samba AD)
In the LAM config panel → Account types → Users, the active modules must be:

| Module | Purpose |
|---|---|
| `windowsUser` | Base AD user attributes (replaces inetOrgPerson for Samba) |
| `posixAccount` | Unix UID/GID/shell attributes |
| `ldapPublicKey` | SSH public key field |

> **Important:** Do NOT use `inetOrgPerson` or `shadowAccount` — these generate wrong LDAP filters for Samba AD users and result in "User count: 0".

#### Smb.conf Change Required
LAM uses plain LDAP binds (no signing). Samba rejects these by default. Add to `/etc/samba/smb.conf` under `[global]`:
```ini
ldap server require strong auth = no
```
Then: `sudo systemctl restart samba-ad-dc`

#### Gotchas Encountered

**Port 8080 already allocated**
Changed to 8181:
```bash
sed -i 's/"8080:80"/"8181:80"/' /opt/lam/docker-compose.yml
```

**LDAP error 8 — "Stronger authentication required"**
Samba requires signed LDAP by default. Fix: add `ldap server require strong auth = no` to smb.conf and restart samba-ad-dc.

**LDAP error 52e — "Invalid credentials"**
LAM's `lam.conf` `Admins` field defaulted to `cn=admin,DC=corp,DC=zephyr,DC=internal` (non-existent DN) instead of picking up the `LDAP_ADMIN_DN` env var. Fixed with:
```bash
docker exec lam sed -i \
  's|Admins: cn=admin,DC=corp,DC=zephyr,DC=internal|Admins: CN=Administrator,CN=Users,DC=corp,DC=zephyr,DC=internal|' \
  /var/lib/ldap-account-manager/config/lam.conf
```

**User count: 0**
LAM was configured with OpenLDAP modules (`inetOrgPerson`, `shadowAccount`) which generate wrong LDAP filters for Samba AD. Fixed by switching modules to `windowsUser` + `posixAccount` + `ldapPublicKey` in the config panel.

**`!` in password causes zsh history expansion**
When using `ldapsearch -w "SafireAdmin2024!"` the `!` is interpreted by zsh. Use single quotes: `-w 'SafireAdmin2024!'`

#### Verification
```bash
# Confirm LAM can see users:
# → Browse to http://10.1.16.20:8181/lam → Users → should show 4 users

# Confirm SSH key pipeline works after adding key via LAM:
sudo sss_ssh_authorizedkeys mrodriguez
# → Should output the public key
```

---

### 4b — Developer Self-Service: Authentik → Samba sync (Option B) ⚠️ DEPLOY ON DC

#### Why not LAM self-service / Flask-only
- LAM self-service is **LAM Pro** only (not in the free image).
- A standalone Flask app was considered but **does not** give SSO — you asked for **Authentik login** and keys in one place.

#### Chosen solution: Option B
1. Devs sign into **Authentik** (SSO) and edit **`sshPublicKey`** on their profile (same attribute name as in RAC docs: `user.attributes.sshPublicKey` — configure prompts/stages in Authentik so this field exists when they save).
2. A **scheduled sync** (Python script in the vault) reads the Authentik Core Users API and **writes** `sshPublicKey` + `ldapPublicKey` objectClass on the matching Samba user (`sAMAccountName` = Authentik `username`).
3. Sparks **unchanged**: still **SSSD** + `sss_ssh_authorizedkeys` reading from Samba.

**Implementation:** `Scripts/authentik-samba-ssh-sync/` (`sync.py`, `requirements.txt`, `README.md`). Run on the DC with env vars (`AUTHENTIK_URL`, `AUTHENTIK_TOKEN`, `LDAP_*`). Use `--dry-run` first.

**Safety:** Users with **no** `sshPublicKey` key in Authentik attributes are **skipped** (Samba keys are not wiped).

#### Still interim: admin can use LAM
Until Authentik profile + sync are live, admins can still paste keys in LAM (`http://10.1.16.20:8181/lam`) as before.

---

## Step 5 — Audit Logging & Compliance ❌ NOT YET STARTED

Planned stack: `auditd` on each Spark + Wazuh SIEM. See [[05 - Audit Logging & Compliance]] for plan.

---

## AI Agent Handoff Context

If you are an AI agent picking this up, read this section carefully before doing anything else.

### Current State Summary

| Component | Status | Notes |
|---|---|---|
| Samba 4 AD DC | ✅ Working | `corp.zephyr.internal` on `10.1.16.20` |
| SSSD on all 4 Sparks | ✅ Working | Domain auth + sudo + SSH keys |
| Sudo via LDAP | ✅ Working | mrodriguez has NOPASSWD:ALL |
| SSH keys via LDAP | ✅ Working | Confirmed with `sss_ssh_authorizedkeys` on sample users; **empty `sss_ssh_authorizedkeys <user>` ⇒ no pubkey path** — see Step 3b (`drush` incident) |
| LAM Admin UI | ✅ Working | `http://10.1.16.20:8181/lam` |
| Dev SSH keys via Authentik → Samba | ⚠️ Script in vault; deploy + schedule on DC | `Scripts/authentik-samba-ssh-sync/` |
| Audit logging (Wazuh) | ❌ Not started | |

### What to Work On Next

**Priority 1 — Deploy Authentik → Samba SSH sync (Step 4b, Option B)**
- Copy `Scripts/authentik-samba-ssh-sync/` to the DC (e.g. `/opt/authentik-samba-ssh-sync`), install `requirements.txt`, create a **read-capable Authentik API token** and store **LDAP bind password** in `/etc/safire/authentik-env` (mode `600`), not in git.
- In Authentik, ensure user profile / flow writes `attributes.sshPublicKey` (list or newline-separated string).
- Run `sync.py --dry-run`, then `sync.py`; add **cron** or **systemd timer** every 5 minutes (or webhook from Authentik events).
- LDAP: `ldap://10.1.16.20` — same unsigned LDAP caveat as LAM (`ldap server require strong auth = no`).

**Priority 2 — Audit logging (Step 5)**
- `auditd` on each Spark
- Wazuh agent → central Wazuh manager

### Key File Locations

**On the DC (`10.1.16.20`):**
- Samba config: `/etc/samba/smb.conf`
- Samba LDB: `/var/lib/samba/private/sam.ldb`
- Kerberos config: `/etc/krb5.conf`
- LAM compose: `/opt/lam/docker-compose.yml`
- LAM config (inside container): `/var/lib/ldap-account-manager/config/lam.conf`

**On each Spark:**
- SSSD config: `/etc/sssd/sssd.conf`
- NSSwitch: `/etc/nsswitch.conf`
- LDAP config: `/etc/ldap/ldap.conf`
- SSHD config: `/etc/ssh/sshd_config`
- DNS routing: `/etc/systemd/resolved.conf.d/corp-zephyr.conf`

### SSH Aliases (admin Mac `~/.zshrc`)
```bash
alias think_center="ssh -i /Users/safire/.ssh/think_center safire@10.1.16.20"
alias spark1='ssh safire1@10.1.16.10'
alias spark2='ssh srv-dgxs-02@10.1.16.11'
alias spark3='ssh srv-dgxs-03@10.1.16.12'
alias spark4='ssh srv-dgxs2-01@10.1.16.13'
```

---

**Back to:** [[IAM Overview]]
