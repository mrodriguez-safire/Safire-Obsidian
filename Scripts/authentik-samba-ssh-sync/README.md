# Authentik → Samba SSH key sync (Option B)

Syncs SSH public keys from **Authentik user attributes** into **Samba AD** (`sshPublicKey` on each user). Sparks keep using SSSD + `sss_ssh_authorizedkeys` — no LDAP Outpost on the SSH path.

## Authentik side

1. **API token:** In Authentik → **Directory → Tokens & App passwords** (or **System → API Tokens**), create a token with rights to read users (scope: read `authentik_core.user` or use a service account with API access).
2. **User attribute:** Keys must live under `user.attributes.sshPublicKey` (default). Use a **list of strings** (one key per line is also accepted as a single string with newlines).  
   - If you use a different key name, set `AUTHENTIK_SSH_ATTR` to match.
3. **Profile UI:** Add a prompt/stage so users can edit `sshPublicKey` (see Authentik docs for custom user attributes / RAC SSH keys). Until the attribute exists on a user, the sync **skips** that user (does not wipe Samba).

## Samba / LDAP side

- Plain LDAP to `ldap://10.1.16.20:389` with a bind that can modify users (e.g. `CN=Administrator,CN=Users,...`).
- `ldap server require strong auth = no` must remain in `smb.conf` if you use unsigned LDAP (already set for LAM per session log).
- Each user needs the auxiliary `ldapPublicKey` object class; the script **adds** it if missing.

## Run on the DC (example)

```bash
cd /opt/authentik-samba-ssh-sync   # copy this folder there
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

export AUTHENTIK_URL='http://127.0.0.1:9000'
export AUTHENTIK_TOKEN='...'   # from Authentik UI
export LDAP_URI='ldap://127.0.0.1:389'
export LDAP_BIND_DN='CN=Administrator,CN=Users,DC=corp,DC=zephyr,DC=internal'
export LDAP_BIND_PASSWORD='...'   # use a secrets file or vault, not shell history
export LDAP_USERS_BASE='CN=Users,DC=corp,DC=zephyr,DC=internal'

python3 sync.py --dry-run
python3 sync.py
```

## Schedule

```cron
*/5 * * * * cd /opt/authentik-samba-ssh-sync && . .venv/bin/activate && set -a && . /etc/safire/authentik-env && set +a && python3 sync.py >> /var/log/authentik-ssh-sync.log 2>&1
```

(Optional) Trigger from Authentik **Events → Notification** webhook to `curl` a systemd socket or a tiny wrapper that runs `sync.py` once.

## Linux admins group sync (`group_sync.py`)

Admins manage who has sudo everywhere by adding/removing users in the Authentik group whose **slug** is `linux-admins` (create that group in **Directory → Groups**). This script makes Samba AD’s **`linux-admins`** match that Authentik group (minus a small exclude list).

**Environment:**

- `AUTHENTIK_URL`, `AUTHENTIK_TOKEN` — same as `sync.py`.
- `AUTHENTIK_LINUX_ADMINS_GROUP_SLUG` — default `linux-admins`.
- `LINUX_ADMINS_EXCLUDE` — comma-separated **lowercase** usernames never **removed** from Samba (default `Administrator,krbtgt,Guest`).

**On the DC:**

```bash
export AUTHENTIK_URL='http://127.0.0.1:9000'
export AUTHENTIK_TOKEN='...'
python3 group_sync.py --dry-run          # shows ADD/REM
python3 group_sync.py --use-sudo        # if not root
```

Users must **exist in Samba AD** with the **same username** as in Authentik; otherwise `addmembers` fails (by design). After changes, on a Spark: `sudo sss_cache -u USER`.

Schedule alongside `sync.py` if you use both.

## Related vault notes

- [[IAM Setup Session Log]] — Option **B** chosen; LAM remains for admin overrides if desired.
