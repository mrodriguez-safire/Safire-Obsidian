#!/usr/bin/env python3
"""
File Purpose Summary
  One-way sync of SSH public keys from Authentik user profiles into Samba Active
  Directory LDAP (`sshPublicKey` + `ldapPublicKey`), so existing SSSD /
  `sss_ssh_authorizedkeys` on Sparks pick up keys without a second LDAP path.

Responsibilities & Behavior
  - Paginates Authentik Core Users API and reads the configured attribute
    (default: `sshPublicKey` in `user.attributes`).
  - Resolves each Authentik `username` to an AD user under `LDAP_USERS_BASE`
    via `sAMAccountName`.
  - Ensures auxiliary `objectClass: ldapPublicKey` exists, then replaces
    multi-valued `sshPublicKey` to match Authentik (empty list clears keys).
  - Supports `--dry-run` (no LDAP writes).

Context & Architectural Notes
  - Authentik is the UX for developers; Samba AD remains the enforcement store
    for SSSD. Requires plain LDAP bind (see `ldap server require strong auth`
    on Samba) or LDAPS with proper certs if you tighten security later.
  - Run on a schedule (cron/systemd timer) or trigger from Authentik webhooks
    by calling this script after events (optional follow-up).

Timestamps
  Created At (ISO): 2026-03-27T12:00:00Z
  Created At (PT): 2026-03-27T05:00:00-07:00
  Updated At (ISO): 2026-03-27T12:00:00Z
  Updated At (PT): 2026-03-27T05:00:00-07:00
  Updated By: AI
"""

from __future__ import annotations

import argparse
import os
import sys
from typing import Any
from urllib.parse import urljoin, urlparse

import requests
from ldap3 import ALL, BASE, MODIFY_ADD, MODIFY_REPLACE, SUBTREE, Connection, Server
from ldap3.core.exceptions import LDAPException


def _env(name: str, default: str | None = None) -> str:
    val = os.environ.get(name, default)
    if val is None or val == "":
        raise SystemExit(f"Missing required environment variable: {name}")
    return val


def _normalize_keys(raw: Any) -> list[str]:
    if raw is None:
        return []
    if isinstance(raw, list):
        lines: list[str] = []
        for item in raw:
            lines.extend(_normalize_keys(item))
        return [x for x in (s.strip() for s in lines) if x]
    if isinstance(raw, str):
        parts = []
        for line in raw.replace("\r\n", "\n").split("\n"):
            line = line.strip()
            if line:
                parts.append(line)
        return parts
    return []


def fetch_authentik_users(
    base_url: str, token: str, attr_name: str, timeout: int
) -> dict[str, list[str] | None]:
    """
    Returns mapping username -> key list, or None if `attr_name` is absent in Authentik
    (skip — do not modify Samba, so we never wipe keys just because a user never
    opened the SSH-key UI).
    """
    session = requests.Session()
    session.headers.update({"Authorization": f"Bearer {token}"})
    users: dict[str, list[str] | None] = {}
    # Authentik v3: pagination uses top-level "next"
    next_url: str | None = urljoin(base_url.rstrip("/") + "/", "api/v3/core/users/")
    while next_url:
        r = session.get(next_url, timeout=timeout)
        r.raise_for_status()
        payload = r.json()
        for u in payload.get("results", []):
            username = u.get("username")
            if not username:
                continue
            attrs = u.get("attributes") or {}
            if attr_name not in attrs:
                users[str(username)] = None
            else:
                users[str(username)] = _normalize_keys(attrs.get(attr_name))
        next_url = payload.get("next")
        if next_url and not urlparse(next_url).netloc:
            next_url = urljoin(base_url.rstrip("/") + "/", next_url.lstrip("/"))
    return users


def ldap_connect(uri: str, bind_dn: str, bind_pw: str, timeout: int) -> Connection:
    server = Server(uri, get_info=ALL, connect_timeout=timeout)
    conn = Connection(server, user=bind_dn, password=bind_pw, auto_bind=True)
    return conn


def find_user_dn(conn: Connection, users_base: str, username: str) -> str | None:
    conn.search(
        search_base=users_base,
        search_filter=f"(sAMAccountName={username})",
        search_scope=SUBTREE,
        attributes=["distinguishedName"],
    )
    if not conn.entries:
        return None
    return str(conn.entries[0].entry_dn)


def ensure_ldap_public_key_class(conn: Connection, dn: str) -> None:
    conn.search(
        search_base=dn,
        search_filter="(objectClass=*)",
        search_scope=BASE,
        attributes=["objectClass"],
    )
    if not conn.entries:
        raise RuntimeError(f"Entry vanished: {dn}")
    ocs = [str(x) for x in conn.entries[0].objectClass.values]
    if "ldapPublicKey" in ocs:
        return
    conn.modify(dn, {"objectClass": [(MODIFY_ADD, ["ldapPublicKey"])]})
    if conn.result["result"] != 0:
        raise LDAPException(conn.result)


def replace_ssh_keys(conn: Connection, dn: str, keys: list[str]) -> None:
    # REPLACE entire multi-valued attribute
    conn.modify(dn, {"sshPublicKey": [(MODIFY_REPLACE, keys)]})
    if conn.result["result"] != 0:
        raise LDAPException(conn.result)


def sync_one(
    conn: Connection,
    users_base: str,
    username: str,
    keys: list[str],
    dry_run: bool,
) -> str:
    dn = find_user_dn(conn, users_base, username)
    if not dn:
        return f"SKIP (no AD user): {username}"
    if dry_run:
        return f"DRY-RUN would set {len(keys)} key(s) for {username} -> {dn}"
    ensure_ldap_public_key_class(conn, dn)
    replace_ssh_keys(conn, dn, keys)
    return f"OK {username}: {len(keys)} key(s) -> {dn}"


def main() -> int:
    p = argparse.ArgumentParser(description="Sync Authentik sshPublicKey -> Samba AD LDAP")
    p.add_argument("--dry-run", action="store_true", help="Fetch Authentik only; no LDAP writes")
    p.add_argument("--timeout", type=int, default=30, help="HTTP/LDAP timeout seconds")
    args = p.parse_args()

    base_url = _env("AUTHENTIK_URL", "http://127.0.0.1:9000").rstrip("/")
    token = _env("AUTHENTIK_TOKEN")
    attr_name = os.environ.get("AUTHENTIK_SSH_ATTR", "sshPublicKey")

    ldap_uri = _env("LDAP_URI", "ldap://127.0.0.1:389")
    bind_dn = _env("LDAP_BIND_DN")
    bind_pw = _env("LDAP_BIND_PASSWORD")
    users_base = _env("LDAP_USERS_BASE", "CN=Users,DC=corp,DC=zephyr,DC=internal")

    try:
        ak_users = fetch_authentik_users(base_url, token, attr_name, args.timeout)
    except requests.RequestException as e:
        print(f"Authentik API error: {e}", file=sys.stderr)
        return 1

    if not ak_users:
        print("No users returned from Authentik.", file=sys.stderr)
        return 1

    to_touch = {k: v for k, v in ak_users.items() if v is not None}
    for username, keys in sorted(ak_users.items()):
        if keys is None:
            print(f"SKIP (no {attr_name} in Authentik): {username}")

    if not to_touch:
        print(
            "No users have the SSH attribute set in Authentik yet — nothing to sync.",
            file=sys.stderr,
        )
        return 0

    try:
        conn = ldap_connect(ldap_uri, bind_dn, bind_pw, args.timeout)
    except LDAPException as e:
        print(f"LDAP bind failed: {e}", file=sys.stderr)
        return 1

    errors = 0
    for username, keys in sorted(to_touch.items()):
        try:
            msg = sync_one(conn, users_base, username, keys, args.dry_run)
            print(msg)
        except Exception as e:
            errors += 1
            print(f"ERR {username}: {e}", file=sys.stderr)

    conn.unbind()
    return 1 if errors else 0


if __name__ == "__main__":
    raise SystemExit(main())
