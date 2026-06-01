# IAM Setup Scripts

Automated setup for the Safire Identity & Access Management stack.
See [[IAM Overview]] for architecture context.

## Scripts


| Script / folder | Runs on | Covers |
|---|---|---|
| `setup-dc.sh` | DC | Samba AD, sudoers OU, Samba audit logging, rsyslog forwarding |
| `enroll-client.sh` | Each client | SSSD enrollment, sudo policy, auditd, rsyslog, Wazuh agent |
| `authentik-samba-ssh-sync/sync.py` | DC (cron) | **Option B:** copy Authentik `sshPublicKey` → Samba LDAP for SSSD |


## Run Order

1. **Edit config blocks** in both scripts before running anything
2. **On the DC:** `sudo bash setup-dc.sh`
3. **On each client:** `sudo bash enroll-client.sh`
4. **Manual:** Set up Authentik via web UI — see [[04 - Authentik SSO Setup]]
5. **Manual:** Register Wazuh agents on the manager — see [[05 - Audit Logging & Compliance]]

## What Is NOT Automated

- **Authentik web UI setup** — LDAP source binding, MFA config, app providers (Doc 04, Steps 4-7)
- **Wazuh agent registration** — run `sudo /var/ossec/bin/manage_agents` on the manager after enrolling clients
- **Adding domain users** — use `samba-tool user create` after DC setup (commands printed at end of `setup-dc.sh`)

