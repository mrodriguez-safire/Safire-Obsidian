---
tags: [infrastructure]
---

# 04 — Authentik SSO Setup

**Parent:** [[IAM Overview]]
**Previous:** [[03 - Sudo Policy Management]]
**Next:** [[05 - Audit Logging & Compliance]]

---

## Overview

Authentik is a self-hosted identity provider that handles SSO for web applications using OIDC, OAuth2, and SAML. It binds to the Samba LDAP backend so there is a single user directory — users provisioned in Samba automatically appear in Authentik. It also provides a web UI for managing users, groups, and access policies, and has built-in MFA support (TOTP and WebAuthn).

---

## Prerequisites

- Samba AD DC is running ([[01 - Samba 4 AD DC Setup]])
- Docker and Docker Compose installed on the target server
- A hostname or internal DNS record for the Authentik instance (e.g. `auth.corp.safire.local`)

Install Docker if needed:
```bash
curl -fsSL https://get.docker.com | sudo sh
sudo usermod -aG docker $USER
```

---

## Step 1 — Create the Authentik Directory

```bash
mkdir -p /opt/authentik && cd /opt/authentik
```

Download the official Docker Compose file:
```bash
curl -o docker-compose.yml \
  https://goauthentik.io/docker-compose.yml
```

---

## Step 2 — Generate a Secret Key and Set Environment Variables

```bash
# Generate a secret key
openssl rand -base64 36 | tr -d '\n' > secret_key.txt
cat secret_key.txt
```

Create a `.env` file:
```bash
nano /opt/authentik/.env
```

```env
PG_PASS=your_postgres_password_here
AUTHENTIK_SECRET_KEY=your_secret_key_from_above
AUTHENTIK_ERROR_REPORTING__ENABLED=false

# Optional: set your internal domain
AUTHENTIK_DEFAULT_HTTP_BINDING=0.0.0.0
```

---

## Step 3 — Start Authentik

```bash
docker compose up -d
```

Watch the logs to confirm startup:
```bash
docker compose logs -f server
```

Once running, access the setup wizard at:
```
http://<server-ip>:9000/if/flow/initial-setup/
```

Create the initial admin account here.

---

## Step 4 — Bind Authentik to Samba LDAP

This connects Authentik to your Samba AD so users sync automatically.

In the Authentik web UI:

1. Go to **Directory → Federation & Social login**
2. Click **Create → LDAP Source**
3. Fill in:

| Field               | Value                                                  |
| ------------------- | ------------------------------------------------------ |
| Name                | `Samba AD`                                             |
| Slug                | `samba-ad`                                             |
| Server URI          | `ldap://192.168.1.10`                                  |
| Bind CN             | `CN=Administrator,CN=Users,DC=corp,DC=safire,DC=local` |
| Bind Password       | *(your Administrator password)*                        |
| Base DN             | `DC=corp,DC=safire,DC=local`                           |
| User object filter  | `(objectClass=person)`                                 |
| Group object filter | `(objectClass=group)`                                  |
| User DN             | `CN=Users,DC=corp,DC=safire,DC=local`                  |
| Group DN            | `CN=Users,DC=corp,DC=safire,DC=local`                  |

4. Click **Save**
5. Click **Sync** to do an initial user import

> 💡 **Tip:** Create a dedicated read-only LDAP service account in Samba for Authentik rather than using Administrator. See [[01 - Samba 4 AD DC Setup]] for the `samba-tool user create` command.

---

## Step 5 — Enable MFA

In the Authentik web UI:

1. Go to **Flows & Stages → Stages**
2. Find the `default-authentication-mfa-validation` stage
3. Edit it and enable **TOTP** and/or **WebAuthn** as device classes
4. Ensure the default authentication flow includes this stage

Users will be prompted to enroll MFA on next login.

---

## Step 6 — Connect a Web Application (OIDC Example)

For each internal web app you want to protect with SSO:

1. Go to **Applications → Providers**
2. Click **Create → OAuth2/OpenID Provider**
3. Set:
   - **Name:** Your app name
   - **Client ID:** auto-generated (copy this for your app config)
   - **Client Secret:** auto-generated (copy this)
   - **Redirect URIs:** Your app's callback URL (e.g. `https://grafana.corp.safire.local/login/generic_oauth`)
4. Go to **Applications → Applications**
5. Create a new application, link it to the provider you just created
6. In your web app's config, set:
   - **Auth URL:** `http://auth.corp.safire.local/application/o/<slug>/authorize/`
   - **Token URL:** `http://auth.corp.safire.local/application/o/<slug>/token/`
   - **User info URL:** `http://auth.corp.safire.local/application/o/userinfo/`
   - **Client ID / Secret:** from above

---

## Step 7 — Set Up a Proxy Provider (for Apps Without OIDC Support)

For apps that don't support OIDC natively, Authentik can act as a forward auth proxy.

1. Create an **Outpost** (go to **Applications → Outposts**)
2. Add a **Proxy Provider** for the app
3. Configure your reverse proxy (Nginx, Traefik, Caddy) to forward auth headers to the Authentik outpost

This is useful for internal tools like Netdata, older dashboards, or anything without native SSO.

---

## Ongoing Administration

| Task | Location in UI |
|---|---|
| View all users | Directory → Users |
| Manually sync from LDAP | Directory → Federation → Samba AD → Sync |
| Add/edit applications | Applications → Applications |
| View login audit log | Events → Logs |
| Manage MFA enrollment | Directory → Users → select user → Devices |
| Create access policies | Policies → Policies |

---

## Troubleshooting

| Issue | Fix |
|---|---|
| LDAP sync fails | Check bind credentials and that port 389 is open between Authentik and DC |
| Users not appearing after sync | Check user object filter matches your schema, verify sync ran |
| MFA not prompting | Confirm the authentication flow includes the MFA validation stage |
| App redirect failing | Double-check Redirect URI matches exactly (trailing slash matters) |
| Container not starting | Check `.env` for missing `AUTHENTIK_SECRET_KEY` or `PG_PASS` |

---

**Next:** [[05 - Audit Logging & Compliance]]
