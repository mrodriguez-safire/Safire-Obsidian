---
type: meeting
date: 2026-04-23
meeting_title: Epik Systems (Tim) — CMMC, security, and engineering impact
source_recording: Epik systems Tim CEO.m4a
transcription_model: ggml-large-v3-turbo.bin
language: en
participants:
  - Tim (Epik Systems — guest)
  - Darren
tags:
  - meeting
  - cmmc
  - security
  - compliance
  - epik-systems
  - engineering
topics:
  - CMMC Level 1 and Level 2 roadmap and timelines
  - CUI, scoping, and minimizing engineering disruption
  - SDLC maturity, pen testing, logging, and approved software
  - AI/LLM and vendor use policies, enterprise agreements
  - Future frameworks (e.g. FedRAMP) and multi-site / physical security
cursor_prompt_version: meeting_note:v1
transcript_path: "[[Tooling/transcripts/2026-04-23T09-28-Epik-systems-Tim-CEO.txt]]"
---

## Summary

A host opened by framing the org’s need to level up on **data security, data management, and certifications** to qualify for larger government-related work, and introduced **Tim** from **Epik** to share what the team should expect on the path to **CMMC Level 2** and to draw on his prior experience in regulated and startup environments. Tim (Epik) described his background in healthcare, financial services, subprime/mortgage-era work, recent startup and AI/cyber consulting work, and a product focus on **AI security and privacy**. He explained how he tries to **wrap the business in a compliance shell** (firewalls, routers, rules) while keeping engineering as **innovative and un-disrupted** as possible, with **maturity in the SDLC** (dev/prod, pipelines, test and security automation) as a core theme.

The discussion covered **CUI** (sensitive but unclassified government data): limiting who touches it, enclaving it, and **not** scoping the entire company and every system on day one because that would be heavy and slow. He outlined **~110 controls for CMMC Level 2**, touching onboarding, **software inventory**, logging, **pen testing**, and training, and the progression from **Level 1 (self-assessment, ~68 controls in his description)** to **Level 2 (third-party assessor, evidence, ~90 days of operation/history in his telling)**. He gave a **rough timeline**: work toward **Level 1 in roughly the next three to four weeks**, and **Level 2 toward the end of the year**, subject to systems producing evidence, training, and scheduling the assessor.

Tim warned about **free/public AI services** reusing training data, recommended **enterprise relationships** and a future **company policy** on which models and tools are approved, and said to **start with Darren** for new tools and use cases. He also discussed **penetration testing** (automated and red team), **Slack and agent** misconfiguration risks, **approved OS distros** (e.g. Red Hat family vs. niche lab distros) for production, and **MFA, least privilege, role-based access**, logging/SIEM, and physical controls (badges, doors) as **Level 2** gets closer. **FedRAMP IL5/6** and the **FedRAMP “shopping list”** were mentioned as a **longer** strategic/approval track, not the immediate CMMC focus. A question about whether **the other building (9530)** would get the same security treatment was **not** answered with specifics; Tim pointed to **Darren as the hub** and “source of truth” for scope across buildings as plans solidify. Other names (e.g. **John, Kevin, Russ, Glenn, Derrick/Darren** as transcribed) appear in Q&A; **Derrick vs. Darren** may be transcription ambiguity for the same person in places.

## Action items

- **Use Darren** as the primary contact for new **AI/LLM tools**, plugins, and **vendor assessment** before broad adoption; pursue **enterprise agreements** where the company can so data is contractually protected (as discussed, not a formal assignment in the transcript).
- **Request review / open a ticket** before plugging **agents** or unvetted tools into **Slack** and other systems, so configuration stays controlled (behavior described as expected going forward, not a named assignee in the text).

## Open questions

- **9530 (second building)**: Whether and how it will be brought into the **same security/access scope** as the main site was **not** decided in detail in the recording; follow **Darren** as source of truth when available.
- Exact **access control** product and program decisions were described as **not** finalized yet in the relevant exchange.
- **Company AI policy** (which models, Zoom/meeting recording rules, etc.) is **to be defined** with **Darren** and leadership, per Tim—not settled in this session.

## Risks

- **Data exfiltration via consumer/free AI** (training on user content) and **unapproved vendor tools** without **SOC 2**-style review.
- **Regulatory/pastoral failures** (e.g. **pen test** gaps, **open S3**-type mistakes) and **tighter government expectations** on security evidence.
- **Rapidly improving offensive AI** (industry trend discussed) and **over-permissioned internal agents** (e.g. broad access in a biotech example).
- **Misconfigured collaboration tools** (e.g. **Slack** and plugins) and **insider/physical** issues (e.g. swag, public spaces) that adversaries can leverage.
