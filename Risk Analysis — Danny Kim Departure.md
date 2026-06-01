# Risk Analysis — Danny Kim Departure
**Date:** 2026-04-27  
**Author:** Mario Rodriguez  
**Status:** Draft  
**Context:** Danny Kim (Engineering Lead/Manager, dkim@safire.co) has resigned. This document assesses engineering and skills exposure across active workstreams, with particular focus on the ARES project.

---

## Executive Summary

Danny was one of the most cross-functional contributors on the team — holding simultaneous ownership across systems engineering, project management, government/contract liaison, and technical architecture. His departure creates meaningful exposure in several non-technical areas that are less visible but operationally critical. The cell stack work, while associated with Danny, is assessed by the team as **low risk** with minimal knowledge gap. The higher risks lie in contract/government relationships, system design authority, and several backlogged but required project management deliverables.

---

## Risk Areas

### 🔴 HIGH RISK

#### 1. Government & Contract Liaison
Danny was the primary owner of the government-facing workstream on ARES. He personally identified the TPOC (Technical Point of Contact) and contracting officer (SAF-61, completed). However, several downstream deliverables that depend on that relationship remain open:

- **SAF-24** – Review contract modifications *(Backlog)*
- **SAF-26** – Define contract deliverables *(Backlog)*
- **SAF-63** – Define technical data package *(Backlog, spans Mgt + Systems)*

The risk here is not just task handoff — it's relationship continuity with the government customer. Danny was the face of this workstream. No other team member has been identified as a backup.

**Recommended Action:** Identify who will own the government liaison role immediately. Brief them on the TPOC and CO relationships before Danny's offboarding window closes. Prioritize completing SAF-24 and SAF-63.

---

#### 2. System Design Authority
Danny was the named reviewer for system-level design decisions. As recently as April 20, Justin Mayer explicitly asked Danny to review the system design when he returned from sick leave. SAF-302 (System Level Review — Dalus) sits unstarted at the **System Design Lockdown** milestone with 5 story points.

- **SAF-302** – System Level Review (Dalus) *(Todo — System Design Lockdown milestone)*

Without a clear successor as system design authority, this milestone is at risk of slipping or of being progressed without adequate review coverage.

**Recommended Action:** Assign SAF-302 to a named successor immediately. This should not wait — the System Design Lockdown milestone is a hard gate.

---

### 🟡 MEDIUM RISK

#### 3. ARES Project Schedule & Timeline
Danny owned the project management workstream for ARES. Two timeline-facing issues remain open and unassigned:

- **SAF-364** – ARES Timeline Review *(Todo, 2 points)*
- **SAF-25** – Create project schedule *(Backlog)*

Without a schedule owner, the team lacks a formal baseline to track against. This becomes acute as the project moves into System Design Lockdown and downstream milestones.

**Recommended Action:** Assign PM ownership of ARES explicitly to a named person. SAF-364 should be prioritized this sprint.

---

#### 4. Requirements Completeness (ARES CASE V2)
Danny drove requirements definition across both the ARES Pack and ARES Case V2. The following remain unresolved:

- **SAF-29** – ARES CASE V2 Requirements *(Backlog)*
- **SAF-31** – Descoping of requirements *(Backlog — child of SAF-29)*
- **SAF-163** – Define use cases *(Backlog — Charge, Carry, HMI categories)*

These aren't blockers today, but they will become blockers at Requirements Lockdown if not picked up.

**Recommended Action:** Reassign to Justin Mayer or Liz Wang, who were active collaborators on requirements work. Ensure context from Danny is captured before his last day.

---

#### 5. Battery Testing Strategy
Danny held detailed and opinionated views on the testing approach — specifically, he distinguished between manufacturing quality testing vs. design verification, and had identified third-party testing partners (Element, TUV SUD, UL) as a potential path for battery validation. This judgment is not documented in any Linear ticket.

**Recommended Action:** Schedule a knowledge transfer session (even async via Loom or Slack message) to capture Danny's testing philosophy before he leaves.

---

#### 6. C2ARC / TACFI — ComBatUtil Software
Danny was active in the `#dp-c2arc-tacfi` channel and shared materials on ComBatUtil Software. The depth of his involvement there is unclear from available data, but the channel appears to be a separate program track.

**Recommended Action:** Clarify Danny's scope on C2ARC TACFI. If he had ownership of any integration or architecture decisions there, those need to be surfaced separately.

---

### 🟢 LOW RISK / ACKNOWLEDGED

#### 7. Cell Stack Development
Danny owned the cell stack workstream (SAF-62, SAF-112, SAF-113, SAF-117), including cell array configuration and make-or-buy strategy. The team has assessed this as **not a blocker** with minimal knowledge gap. 

Confirmed in Slack (April 20): the cell array config is **14S6P of 21700s**, which Danny confirmed in a group DM with Mario, Justin, and Liz — so this knowledge is shared.

---

## Open Issues Requiring Reassignment

The following Linear issues are assigned to Danny and need owners:

| Issue | Title | Status | Priority |
|-------|-------|--------|----------|
| SAF-302 | System Level Review (Dalus) | Todo | ⚠️ Milestone gate |
| SAF-364 | ARES Timeline Review | Todo | High |
| SAF-24 | Review contract modifications | Backlog | High |
| SAF-26 | Define contract deliverables | Backlog | High |
| SAF-63 | Define technical data package | Backlog | High |
| SAF-29 | ARES CASE V2 Requirements | Backlog | Medium |
| SAF-31 | Descoping of requirements | Backlog | Medium |
| SAF-163 | Define use cases | Backlog | Medium |
| SAF-25 | Create project schedule | Backlog | Medium |
| SAF-62 | Develop ARES pack cell stack | Backlog | Low (acknowledged) |
| SAF-112 | Determine cell array configuration | Backlog | Low (acknowledged) |
| SAF-113 | Define cells for ARES pack | Backlog | Low (acknowledged) |
| SAF-117 | Make-or-buy strategy for cell stack | Backlog | Low (acknowledged) |

---

## Recommended Immediate Actions

1. **This week:** Secure a knowledge transfer with Danny on government contacts (TPOC/CO), contract obligations, and testing strategy before he offboards.
2. **This sprint:** Reassign SAF-302 and SAF-364 — these are active milestone dependencies.
3. **This sprint:** Designate a new government/contract liaison and brief them.
4. **Backlog triage:** Reassign remaining open issues at the next sprint planning.
5. **C2ARC TACFI:** Explicitly audit Danny's scope there to rule out hidden exposure.

---

*Sources: Linear (ARES project, dkim@safire.co assignments), Slack (#dp-ares-ota, #pd-energy-systems, #id-general, #dp-c2arc-tacfi, group DM)*
