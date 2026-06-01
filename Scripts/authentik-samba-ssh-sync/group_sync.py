#!/usr/bin/env python3
"""
File Purpose Summary
  One-way sync of Authentik group membership into Samba AD's `linux-admins`
  group, so sudo policy (LDAP + SSSD) on all Sparks tracks an admin-controlled
  Authentik group instead of manual `samba-tool` / LAM edits only.

Responsibilities & Behavior
  - Resolves Authentik group by slug (default: linux-admins), collects member
    usernames via Core API.
  - Reads current Samba members with `samba-tool group listmembers linux-admins`.
  - Computes add/remove sets. Optional `LINUX_ADMINS_EXCLUDE` usernames are
    never removed from Samba.
  - Runs `samba-tool group addmembers` / `removemembers` unless `--dry-run`.
  - Warns and skips if an Authentik member has no matching `sAMAccountName`
    check is not done here — addmembers will fail for unknown users; we catch
    and report.

Context & Architectural Notes
  - Run on the DC as root or with passwordless sudo. Same `AUTHENTIK_URL` and
    `AUTHENTIK_TOKEN` pattern as `sync.py`.
  - Authentik is the intended admin UX; Samba remains what SSSD reads. After
    changes, Sparks may need `sss_cache -u <user>` until cache expires.

Timestamps
  Created At (ISO): 2026-03-31T12:00:00Z
  Created At (PT): 2026-03-31T05:00:00-07:00
  Updated At (ISO): 2026-03-31T12:00:00Z
  Updated At (PT): 2026-03-31T05:00:00-07:00
  Updated By: AI
"""

from __future__ import annotations

import argparse
import os
import subprocess
import sys

import requests


def _env(name: str, default: str | None = None) -> str:
    val = os.environ.get(name, default)
    if val is None or val == "":
        raise SystemExit(f"Missing required environment variable: {name}")
    return val


def _exclude_set() -> set[str]:
    raw = os.environ.get("LINUX_ADMINS_EXCLUDE", "Administrator,krbtgt,Guest")
    return {x.strip().lower() for x in raw.split(",") if x.strip()}


def fetch_group_id(session: requests.Session, base_url: str, slug: str, timeout: int) -> str:
    r = session.get(f"{base_url}/api/v3/core/groups/", params={"slug": slug}, timeout=timeout)
    r.raise_for_status()
    results = r.json().get("results") or []
    if not results:
        raise SystemExit(f"No Authentik group with slug={slug!r}")
    for g in results:
        if str(g.get("slug", "")) == slug:
            return str(g["pk"])
    raise SystemExit(f"No Authentik group with exact slug={slug!r}")


def fetch_group_user_ids(
    session: requests.Session, base_url: str, group_id: str, timeout: int
) -> list[str]:
    r = session.get(f"{base_url}/api/v3/core/groups/{group_id}/", timeout=timeout)
    r.raise_for_status()
    users = r.json().get("users")
    if users is None:
        return []
    out: list[str] = []
    for u in users:
        if isinstance(u, dict) and "pk" in u:
            out.append(str(u["pk"]))
        elif u is not None:
            out.append(str(u))
    return out


def fetch_username(session: requests.Session, base_url: str, user_id: str, timeout: int) -> str | None:
    r = session.get(f"{base_url}/api/v3/core/users/{user_id}/", timeout=timeout)
    r.raise_for_status()
    return r.json().get("username")


def authentik_member_names(
    base_url: str, token: str, group_slug: str, timeout: int
) -> set[str]:
    session = requests.Session()
    session.headers["Authorization"] = f"Bearer {token}"
    gid = fetch_group_id(session, base_url, group_slug, timeout)
    user_ids = fetch_group_user_ids(session, base_url, gid, timeout)
    names: set[str] = set()
    for uid in user_ids:
        un = fetch_username(session, base_url, uid, timeout)
        if un:
            names.add(str(un).strip())
    return names


def samba_list_members(sudo: bool) -> set[str]:
    cmd = ["samba-tool", "group", "listmembers", "linux-admins"]
    if sudo:
        cmd = ["sudo"] + cmd
    p = subprocess.run(cmd, capture_output=True, text=True)
    if p.returncode != 0:
        raise RuntimeError(p.stderr.strip() or p.stdout.strip() or "samba-tool failed")
    members: set[str] = set()
    for line in p.stdout.splitlines():
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        # Some versions print "Member users: ..."
        if ":" in line and "Member" in line:
            continue
        members.add(line)
    return members


def samba_add(user: str, sudo: bool, dry_run: bool) -> None:
    cmd = ["samba-tool", "group", "addmembers", "linux-admins", user]
    if sudo:
        cmd = ["sudo"] + cmd
    if dry_run:
        print(f"DRY-RUN: {' '.join(cmd)}")
        return
    p = subprocess.run(cmd, capture_output=True, text=True)
    if p.returncode != 0:
        raise RuntimeError(p.stderr.strip() or p.stdout.strip() or f"addmembers {user}")


def samba_remove(user: str, sudo: bool, dry_run: bool) -> None:
    cmd = ["samba-tool", "group", "removemembers", "linux-admins", user]
    if sudo:
        cmd = ["sudo"] + cmd
    if dry_run:
        print(f"DRY-RUN: {' '.join(cmd)}")
        return
    p = subprocess.run(cmd, capture_output=True, text=True)
    if p.returncode != 0:
        raise RuntimeError(p.stderr.strip() or p.stdout.strip() or f"removemembers {user}")


def main() -> int:
    ap = argparse.ArgumentParser(description="Sync Authentik linux-admins group -> Samba AD")
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--timeout", type=int, default=30)
    ap.add_argument(
        "--use-sudo",
        action="store_true",
        help="Prefix samba-tool with sudo (if not running as root on the DC)",
    )
    args = ap.parse_args()

    base_url = os.environ.get("AUTHENTIK_URL", "http://127.0.0.1:9000").rstrip("/")
    token = _env("AUTHENTIK_TOKEN")
    slug = os.environ.get("AUTHENTIK_LINUX_ADMINS_GROUP_SLUG", "linux-admins")

    use_sudo = args.use_sudo or os.geteuid() != 0

    try:
        ak = authentik_member_names(base_url, token, slug, args.timeout)
    except requests.RequestException as e:
        print(f"Authentik API error: {e}", file=sys.stderr)
        return 1

    exclude = _exclude_set()
    try:
        smb = samba_list_members(use_sudo)
    except Exception as e:
        print(f"Samba list error: {e}", file=sys.stderr)
        return 1

    smb_lower = {x.lower(): x for x in smb}
    ak_lower = {x.lower(): x for x in ak}

    to_add = [ak_lower[k] for k in ak_lower if k not in smb_lower]
    to_remove = [
        smb_lower[k]
        for k in smb_lower
        if k not in ak_lower and k not in exclude
    ]

    errors = 0
    for u in sorted(to_add):
        try:
            print(f"ADD  {u}")
            samba_add(u, use_sudo, args.dry_run)
        except Exception as e:
            errors += 1
            print(f"ERR  ADD {u}: {e}", file=sys.stderr)

    for u in sorted(to_remove):
        try:
            print(f"REM  {u}")
            samba_remove(u, use_sudo, args.dry_run)
        except Exception as e:
            errors += 1
            print(f"ERR  REM {u}: {e}", file=sys.stderr)

    if not to_add and not to_remove:
        print("No changes (Authentik and Samba already match, excluding protected names).")

    return 1 if errors else 0


if __name__ == "__main__":
    raise SystemExit(main())
