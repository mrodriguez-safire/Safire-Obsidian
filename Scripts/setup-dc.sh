#!/usr/bin/env bash
# setup-dc.sh — Samba 4 AD DC setup for Safire
#
# Covers:
#   01 - Samba 4 AD DC Setup
#   03 - Sudo Policy Management (DC side: OU, schema, linux-admins rule)
#   05 - Audit Logging (Samba audit config + rsyslog forwarding)
#
# Run on Ubuntu Server 22.04 LTS as a non-root user with sudo privileges.
# Edit the CONFIG block below before running.

set -euo pipefail

# ─── CONFIG ──────────────────────────────────────────────────────────────────
DC_IP="10.1.16.20"                 # Static IP of this DC
REALM="INTERNAL"                   # Kerberos realm — UPPERCASE
DOMAIN="SAFIRE"                    # NetBIOS/short domain name — UPPERCASE
FQDN="zephyr.internal"             # Fully qualified hostname for this machine
BASE_DN="DC=internal"
ADMIN_PASS="YourStrongPassword123!" # AD Administrator password — change this
LOG_SERVER_IP="10.1.16.20"         # Central syslog / Wazuh manager IP (same machine)
# ─────────────────────────────────────────────────────────────────────────────

LOWER_REALM="${REALM,,}"

info() { echo "[INFO]  $*"; }
ok()   { echo "[OK]    $*"; }
warn() { echo "[WARN]  $*"; }
die()  { echo "[ERROR] $*"; exit 1; }

[[ $EUID -eq 0 ]] || die "Run with sudo: sudo bash $0"

# ── Preflight ─────────────────────────────────────────────────────────────────
info "Setting hostname to $FQDN"
hostnamectl set-hostname "$FQDN"

if ! grep -q "^$DC_IP" /etc/hosts; then
    echo "$DC_IP   $FQDN   ${FQDN%%.*}" >> /etc/hosts
    ok "Added $FQDN to /etc/hosts"
fi

# ── Step 1 — Install Samba ────────────────────────────────────────────────────
info "Installing Samba and dependencies"
debconf-set-selections <<EOF
krb5-config krb5-config/default_realm string $REALM
krb5-config krb5-config/kerberos_servers string $FQDN
krb5-config krb5-config/admin_server string $FQDN
EOF
DEBIAN_FRONTEND=noninteractive apt-get update -q
DEBIAN_FRONTEND=noninteractive apt-get install -y samba krb5-config winbind smbclient
ok "Samba installed"

# ── Step 2 — Stop conflicting services ───────────────────────────────────────
info "Masking conflicting Samba services"
systemctl stop smbd nmbd winbind 2>/dev/null || true
systemctl disable smbd nmbd winbind 2>/dev/null || true
systemctl mask smbd nmbd winbind
ok "smbd, nmbd, winbind masked"

# ── Step 3 — Provision domain ─────────────────────────────────────────────────
info "Provisioning AD domain $REALM (this may take a minute)"
samba-tool domain provision \
    --use-rfc2307 \
    --realm="$REALM" \
    --domain="$DOMAIN" \
    --server-role=dc \
    --dns-backend=SAMBA_INTERNAL \
    --adminpass="$ADMIN_PASS"
ok "Domain provisioned"

# ── Step 4 — Configure Kerberos ──────────────────────────────────────────────
info "Copying Samba-generated krb5.conf"
cp /var/lib/samba/private/krb5.conf /etc/krb5.conf
ok "Kerberos configured"

# ── Step 5 — Start samba-ad-dc ───────────────────────────────────────────────
info "Starting samba-ad-dc"
systemctl unmask samba-ad-dc
systemctl enable samba-ad-dc
systemctl start samba-ad-dc
sleep 3  # Give it a moment before DNS/verification steps
ok "samba-ad-dc running"

# ── Step 6 — Point DNS at itself ──────────────────────────────────────────────
info "Configuring systemd-resolved to use DC for DNS"
tee /etc/systemd/resolved.conf > /dev/null <<EOF
[Resolve]
DNS=$DC_IP
Domains=$LOWER_REALM
EOF
systemctl restart systemd-resolved
ok "DNS configured"

# ── Step 7 — Verify domain ───────────────────────────────────────────────────
info "Verifying domain"
samba-tool domain info "$DC_IP" || warn "domain info check failed — verify manually with: samba-tool domain info $DC_IP"

# ── Step 8 — Sudoers OU and schema (Doc 03) ──────────────────────────────────
info "Creating sudoers OU in LDAP"
samba-tool ou create "OU=sudoers,$BASE_DN" 2>/dev/null || warn "sudoers OU may already exist — skipping"

info "Installing sudo-ldap schema"
DEBIAN_FRONTEND=noninteractive apt-get install -y sudo-ldap 2>/dev/null || true
SCHEMA="/usr/share/doc/sudo-ldap/schema.ActiveDirectory"
if [[ -f "${SCHEMA}.gz" ]]; then
    gunzip -k "${SCHEMA}.gz" 2>/dev/null || true
fi
if [[ -f "$SCHEMA" ]]; then
    ldbadd -H /var/lib/samba/private/sam.ldb "$SCHEMA" 2>/dev/null \
        || warn "Sudo schema may already be loaded — skipping"
    ok "Sudo schema added"
else
    warn "sudo-ldap schema not found at $SCHEMA — add manually per Doc 03"
fi

info "Creating linux-admins group"
samba-tool group add linux-admins 2>/dev/null || warn "linux-admins group may already exist — skipping"

info "Adding linux-admins full-sudo LDAP rule"
LDIF=$(mktemp)
cat > "$LDIF" <<EOF
dn: cn=linux-admins-sudo,ou=sudoers,$BASE_DN
objectClass: top
objectClass: sudoRole
cn: linux-admins-sudo
sudoUser: %linux-admins
sudoHost: ALL
sudoCommand: ALL
sudoOption: !authenticate
description: Full sudo access for linux-admins group
EOF
ldbadd -H /var/lib/samba/private/sam.ldb "$LDIF" 2>/dev/null \
    || warn "Sudo rule may already exist — skipping"
rm -f "$LDIF"
ok "linux-admins sudo rule created"

# ── Samba audit logging (Doc 05 Part 4) ──────────────────────────────────────
info "Enabling Samba audit logging in smb.conf"
if ! grep -q "auth_audit" /etc/samba/smb.conf; then
    sed -i '/^\[global\]/a \\tlog level = 1 auth_audit:3 auth_json_audit:3\n\tlog file = /var/log/samba/log.%m\n\tmax log size = 5000' \
        /etc/samba/smb.conf
    systemctl restart samba-ad-dc
fi
ok "Samba audit logging enabled"

# ── rsyslog forwarding (Doc 05 Part 2) ───────────────────────────────────────
info "Configuring rsyslog to forward logs to $LOG_SERVER_IP"
tee /etc/rsyslog.d/99-central.conf > /dev/null <<EOF
# Forward all logs to central syslog server (TCP)
*.* @@$LOG_SERVER_IP:514
EOF
systemctl restart rsyslog
ok "rsyslog forwarding to $LOG_SERVER_IP:514"

# ── Done ──────────────────────────────────────────────────────────────────────
cat <<EOF

══════════════════════════════════════════════════════════════
 DC setup complete: $FQDN
 Realm:   $REALM
 Base DN: $BASE_DN

 Verify DNS:
   host -t SRV _kerberos._udp.$LOWER_REALM
   host -t SRV _ldap._tcp.$LOWER_REALM

 Test Kerberos:
   kinit administrator@$REALM && klist

 Add a domain user:
   samba-tool user create <username> \\
     --given-name=<First> --surname=<Last> \\
     --mail-address=<user>@$LOWER_REALM \\
     --login-shell=/bin/bash \\
     --unix-home=/home/<username>
   samba-tool user modify <username> --uid-number=10001 --gid-number=10000

 Add user to linux-admins (for sudo):
   samba-tool group addmembers linux-admins <username>

 Next: run enroll-client.sh on each client machine
       then set up Authentik per Doc 04
══════════════════════════════════════════════════════════════
EOF
