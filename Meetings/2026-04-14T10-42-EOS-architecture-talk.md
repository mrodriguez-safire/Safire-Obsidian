---
type: meeting
date: 2026-04-14
meeting_title: EOS architecture and platform foundations
source_recording: EOS architecture talk.m4a
transcription_model: ggml-large-v3-turbo.bin
language: en
participants:
  - Jasmine
  - Corey
  - Mario
  - Lucas
  - Phil
tags:
  - meeting
  - eos
  - architecture
  - ai-stack
  - platform
  - documentation
  - ci-cd
topics:
  - Foundation documentation and EOS-level system diagrams
  - Moving from demo ware toward real product surfaces
  - AI stack status, MCP tools, and sprint demo targets
  - Snowflake and data platform timing
  - Auth, analytics, help, and CI/CD / hosting direction
cursor_prompt_version: meeting_note:v1
transcript_path: "[[Tooling/transcripts/2026-04-14T10-42-EOS-architecture-talk.txt]]"
---

## Summary

The group discussed gaps in **foundation-layer artifacts** for EOS (requirements-style clarity, personas, user stories, and especially a **top-level EOS diagram** above the existing AI-stack diagram on GitHub). There was debate over how heavy formal requirements need to be versus capturing shared understanding in documents so onboarding does not depend on days of tribal knowledge.

Themes included **demo ware versus a credible alpha**: desire for real UI and plumbing even when data is synthetic; **peripheral product needs** (auth with SSO/org structure/RBAC complexity, analytics integration and event taxonomy, help/documentation frameworks, UI standards including accessibility for defense personas); and **ordering**—whether foundational systems precede features or ship in parallel, with agreement that production-bound features need docs/help but disagreement on how early to invest in full help-desk scope.

**Snowflake** was argued as **not a near-term priority** for a small team (cost in the four-to-five-figures-per-month range cited for careless usage, overhead vs. lab/server and cached demo data). **Production-minded CI/CD** was described as largely missing beyond recent PR-related work: desired pattern of feature-branch builds, automated tests, deploy-to-branch endpoints, then staging/production—**hosting targets** (Vercel vs. long-running services, Cloudflare vs. AWS/GCP, Kubernetes/Terraform later) remain undecided.

**AI stack**: demo possible on synthetic data; LLM work connected to Netdata via MCP with bounding for Sapphire domain; target **by end of sprint (~Friday)** for connected flow; chat UI currently terminal with plan to hook a web UI (e.g. Open WebUI-style). Preference voiced to **not overload Jasmine with integration** during her absence—focus her on ontology-wheel component work; others handle chat wiring. **LLM strategy**: configurable per account; use best available models for product work; requirements should allow customer BYO / OpenAI-compatible “code mode” style interfaces while validating specific providers.

Near the end, **volunteers** emerged: one person to **draft the top-level EOS subsystem diagram** (target next business day) for review/merge; another to **lead GitHub Actions** for CI, mapping existing local tests. External **triggers** (contracts, funding/cyber reauthorization) were mentioned as affecting pace of hiring (e.g. DevOps) and work sequencing.

Speaker attribution in the transcript is incomplete; not every contribution is tied to a name.

## Decisions

- **Diagram**: Proceed with a **top-level EOS box** and next-level subsystem breakdown (volunteer to draft, with a follow-up pass to merge/reconcile nodes).
- **CI**: Use **GitHub Actions** as the practical path for CI now; refactor or expand vendors later if needed.
- **Snowflake**: Treat as **future** (on the order of months out), not an immediate build priority, given cost and current scale.
- **LLM product direction**: **Per-account configurability** (local vs cloud); product should stay on strong models where allowed; requirements narrative should cover default plus BYO / compatible APIs.

## Action items

- Draft **top-level EOS / product architecture diagram** (subsystems)—volunteer committed to **by end of day the following day** (as stated in the meeting), then sync to merge nodes.
- **Lead GitHub Actions** CI wiring (map existing test commands into Actions).
- **AI stack sprint target**: integrated demo toward **end of week (Friday)**—connected chat, MCP/tools, Netdata; web UI as finishing step; align with **reduced integration load on Jasmine** (ontology component vs full integration).

## Open questions

- **Exact staging/production hosting** and how front end (e.g. Cloudflare) pairs with long-running backends.
- **Depth of help/support frameworks** vs. feature velocity before first paying customer; what “definition of done” includes for docs per feature.
- **Test strategy** beyond current model/endpoint checks (e.g. MCP servers)—not settled.

## Risks

- **Handing out incomplete demos** (e.g. data center work described as still incomplete) vs. expectation of tabs/features that “do something” coherent.
- **Production path** (data layer, CI/CD, environments) still far from lab-style setups; Docker called out as dev-friendly but not the end state for large-scale deploys.
- **Auth and org/RBAC** complexity described as **weeks** of design work if done thoroughly—timing vs. MVP (e.g. simple SSO URL per org) left as a spectrum.
