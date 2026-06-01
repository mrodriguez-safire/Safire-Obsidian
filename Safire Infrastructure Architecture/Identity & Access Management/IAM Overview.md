---
tags: [infrastructure]
---

# Identity & Access Management (IAM) — Overview

This folder documents the full IAM (Identity & Access Management) stack for managing authentication, authorization, sudo policies, SSO (Single Sign-On), and audit logging across a mixed Linux fleet — including Ubuntu and non-Ubuntu distros such as the Nvidia Spark machines.

> The core stack (Samba 4 + SSSD (System Security Services Daemon)) is Linux-distro agnostic. SSSD and `realm` are available on all major Linux distributions, so client enrollment works the same regardless of whether a machine is running Ubuntu, the Nvidia Spark OS, or anything else.

## Architecture Summary

The stack is built around two core services running on a single on-prem VM, with SSSD (System Security Services Daemon) running on every managed client machine:

```
Samba 4 AD (Active Directory) DC (Domain Controller) — single VM
  └── LDAP (Lightweight Directory Access Protocol) — single source of truth for users and groups
  └── Kerberos — auth tickets for SSH (Secure Shell) / PAM (Pluggable Authentication Modules)
  └── DNS (Domain Name System) — internal name resolution (required by AD)

Authentik (same or secondary VM)
  └── Binds to Samba LDAP backend
  └── SSO (Single Sign-On) via OIDC (OpenID Connect) / SAML (Security Assertion Markup Language) / OAuth2 for web apps
  └── Web UI for user and group management
  └── Built-in MFA (Multi-Factor Authentication) — TOTP (Time-based One-Time Password) / WebAuthn

Each client machine (any Linux distro)
  └── SSSD (System Security Services Daemon) — connects to Samba AD for login and sudo
  └── auditd — local audit logging, forwarded to SIEM (Security Information and Event Management)
  └── rsyslog — ships logs to central aggregator
```

## Compliance Coverage

| Requirement | Solution |
|---|---|
| Centralized auth & access control | Samba AD DC + SSSD |
| Privileged access logging (sudo) | LDAP sudoers + PAM audit logs |
| SSO with MFA | Authentik (TOTP / WebAuthn) |
| Single user store | Samba LDAP — one place to provision and deprovision |
| Audit log forwarding | auditd + rsyslog → Wazuh / Graylog |

## Documents in This Folder

- [[01 - Samba 4 AD DC Setup]] — Install and configure Samba 4 as an AD (Active Directory) DC (Domain Controller) on Ubuntu
- [[02 - SSSD Client Enrollment]] — Enroll Linux client machines into the domain via realm join and SSSD
- [[03 - Sudo Policy Management]] — Centrally manage sudo rules via LDAP-backed sudoers
- [[04 - Authentik SSO Setup]] — Deploy Authentik and bind it to the Samba LDAP backend
- [[05 - Audit Logging & Compliance]] — Configure auditd, rsyslog, and log forwarding for compliance
- [[Developer Access Provisioning]] — Step-by-step guide for onboarding/offboarding developers

## Recommended Implementation Order

1. [[01 - Samba 4 AD DC Setup]]
2. [[02 - SSSD Client Enrollment]]
3. [[03 - Sudo Policy Management]]
4. [[04 - Authentik SSO Setup]]
5. [[05 - Audit Logging & Compliance]]

---
*Related: [[WireGuard]] · [[Ubiquity Dream Pro Max]]*
