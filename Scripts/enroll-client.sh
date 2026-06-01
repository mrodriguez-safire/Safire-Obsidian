#!/usr/bin/env bash
# enroll-client.sh — Enroll an Ubuntu client into the Safire AD domain
#
# Covers:
#   02 - SSSD Client Enrollment
#   03 - Sudo Policy Management (client side: sssd.conf + nsswitch)
#   05 - Audit Logging (auditd rules, rsyslog forwarding, Wazuh agent)
#
# Run on each Ubuntu client as a non-root user with sudo privileges.
# Edit the CONFIG block below before running.

set -euo pipefail

# ─── CONFIG ──────────────────────────────────────────────────────────────────
DC_IP="10.1.16.20"                 # IP of the Samba DC
DOMAIN="internal"                  # Domain — lowercase
REALM="INTERNAL"                   # Kerberos realm — UPPERCASE
BASE_DN="DC=internal"
ADMIN_PASS="YourStrongPassword123!" # AD Administrator password
LOG_SERVER_IP="10.1.16.20"         # Central syslog server IP
WAZUH_MANAGER_IP="10.1.16.20"      # Wazuh manager IP
# ─────────────────────────────────────────────────────────────────────────────

info() { echo "[INFO]  $*"; }
ok()   { echo "[OK]    $*"; }
warn() { echo "[WARN]  $*"; }
die()  { echo "[ERROR] $*"; exit 1; }

[[ $EUID -eq 0 ]] || die "Run with sudo: sudo bash $0"

# ── Step 1 — DNS ──────────────────────────────────────────────────────────────
info "Configuring DNS to point at DC ($DC_IP)"
tee /etc/systemd/resolved.conf > /dev/null <<EOF
[Resolve]
DNS=$DC_IP
Domains=$DOMAIN
EOF
systemctl restart systemd-resolved
sleep 2

if nslookup "zephyr.$DOMAIN" > /dev/null 2>&1; then
    ok "DNS resolving $DOMAIN"
else
    warn "DNS resolution failed — ensure DC is reachable and samba-ad-dc is running"
    warn "Continuing anyway, but realm join may fail"
fi

# ── Step 2 — Install packages ─────────────────────────────────────────────────
info "Installing SSSD, realmd, and supporting packages"
DEBIAN_FRONTEND=noninteractive apt-get update -q
DEBIAN_FRONTEND=noninteractive apt-get install -y \
    sssd sssd-tools realmd adcli krb5-user \
    samba-common-bin oddjob oddjob-mkhomedir packagekit
ok "Packages installed"

# ── Step 3 — Discover domain ──────────────────────────────────────────────────
info "Discovering domain $DOMAIN"
realm discover "$DOMAIN" || die "Domain discovery failed. Is the DC reachable?"

# ── Step 4 — Join domain ──────────────────────────────────────────────────────
info "Joining domain $DOMAIN as Administrator"
echo "$ADMIN_PASS" | realm join --user=Administrator "$DOMAIN"
ok "Domain joined"

# ── Step 5 — Configure SSSD ───────────────────────────────────────────────────
info "Writing /etc/sssd/sssd.conf"
tee /etc/sssd/sssd.conf > /dev/null <<EOF
[sssd]
domains = $DOMAIN
config_file_version = 2
services = nss, pam, sudo

[domain/$DOMAIN]
default_shell = /bin/bash
krb5_store_password_if_offline = True
cache_credentials = True
krb5_realm = $REALM
realmd_tags = manages-system joined-with-adcli
id_provider = ad
fallback_homedir = /home/%u
ad_domain = $DOMAIN
use_fully_qualified_names = False
ldap_id_mapping = False
access_provider = ad
sudo_provider = ad
ldap_sudo_search_base = ou=sudoers,$BASE_DN
EOF
chmod 600 /etc/sssd/sssd.conf
systemctl restart sssd
systemctl enable sssd
ok "SSSD configured and running"

# ── Step 6 — Auto home directory creation ────────────────────────────────────
info "Enabling automatic home directory creation (mkhomedir)"
pam-auth-update --enable mkhomedir
ok "mkhomedir enabled"

# ── Step 7 — Permit all domain users ─────────────────────────────────────────
info "Permitting all domain users to log in"
realm permit --all
ok "All domain users permitted"

# ── Step 8 — nsswitch sudoers (Doc 03) ───────────────────────────────────────
info "Ensuring sudoers line in /etc/nsswitch.conf includes sss"
if grep -q "^sudoers:" /etc/nsswitch.conf; then
    if ! grep -q "^sudoers:.*sss" /etc/nsswitch.conf; then
        sed -i 's/^sudoers:.*/& sss/' /etc/nsswitch.conf
    fi
else
    echo "sudoers: files sss" >> /etc/nsswitch.conf
fi
ok "nsswitch.conf sudoers line configured"

# ── auditd (Doc 05 Part 1) ────────────────────────────────────────────────────
info "Installing auditd"
DEBIAN_FRONTEND=noninteractive apt-get install -y auditd audispd-plugins

info "Writing audit rules to /etc/audit/rules.d/safire.rules"
tee /etc/audit/rules.d/safire.rules > /dev/null <<'EOF'
# Safire audit rules — managed by enroll-client.sh

# Clear existing rules and set buffer size
-D
-b 8192

# Authentication file changes
-w /etc/pam.d/ -p wa -k pam_changes
-w /etc/passwd -p wa -k user_changes
-w /etc/group -p wa -k group_changes
-w /etc/shadow -p wa -k shadow_changes
-w /etc/sudoers -p wa -k sudoers_changes
-w /etc/sudoers.d/ -p wa -k sudoers_changes

# Sudo usage
-a always,exit -F arch=b64 -S execve -F path=/usr/bin/sudo -k sudo_usage
-a always,exit -F arch=b32 -S execve -F path=/usr/bin/sudo -k sudo_usage

# SSH config changes
-w /etc/ssh/sshd_config -p wa -k sshd_config

# Privilege escalation
-a always,exit -F arch=b64 -S setuid -k privilege_escalation
-a always,exit -F arch=b32 -S setuid -k privilege_escalation

# Login/logout
-w /var/log/wtmp -p wa -k login_logout
-w /var/log/btmp -p wa -k failed_logins
-w /var/run/utmp -p wa -k login_logout

# Cron changes
-w /etc/cron.d/ -p wa -k cron_changes
-w /var/spool/cron/ -p wa -k cron_changes
EOF

augenrules --load
systemctl enable auditd
systemctl start auditd
ok "auditd configured with Safire ruleset"

# Enable audisp syslog forwarding if plugin exists
AUDISP_CONF="/etc/audisp/plugins.d/syslog.conf"
if [[ -f "$AUDISP_CONF" ]]; then
    sed -i 's/^active = .*/active = yes/' "$AUDISP_CONF"
    systemctl restart auditd
    ok "audisp syslog plugin enabled"
fi

# ── rsyslog forwarding (Doc 05 Part 2) ───────────────────────────────────────
info "Configuring rsyslog to forward logs to $LOG_SERVER_IP"
tee /etc/rsyslog.d/99-central.conf > /dev/null <<EOF
# Forward all logs to central syslog server (TCP)
*.* @@$LOG_SERVER_IP:514
EOF
systemctl restart rsyslog
ok "rsyslog forwarding to $LOG_SERVER_IP:514"

# ── Wazuh agent (Doc 05 Part 3) ───────────────────────────────────────────────
info "Installing Wazuh agent"
curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH \
    | gpg --dearmor -o /usr/share/keyrings/wazuh.gpg
echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" \
    > /etc/apt/sources.list.d/wazuh.list
DEBIAN_FRONTEND=noninteractive apt-get update -q
DEBIAN_FRONTEND=noninteractive apt-get install -y wazuh-agent

info "Pointing Wazuh agent at manager: $WAZUH_MANAGER_IP"
sed -i "s|<address>.*</address>|<address>$WAZUH_MANAGER_IP</address>|g" \
    /var/ossec/etc/ossec.conf
systemctl enable wazuh-agent
systemctl start wazuh-agent
ok "Wazuh agent installed and running"

# ── Done ──────────────────────────────────────────────────────────────────────
cat <<EOF

══════════════════════════════════════════════════════════════
 Client enrollment complete: $(hostname)
 Domain: $DOMAIN

 Verify enrollment:
   realm list
   id <domain-username>

 Test sudo (as a domain user in linux-admins):
   sudo -l

 Remaining manual step:
   On the Wazuh manager, register this agent:
   sudo /var/ossec/bin/manage_agents
══════════════════════════════════════════════════════════════
EOF
