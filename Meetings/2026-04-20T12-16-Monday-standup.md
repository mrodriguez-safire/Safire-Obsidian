---
type: meeting
date: 2026-04-20
meeting_title: Monday standup — sprint cadence, planning, infra, and schedule
source_recording: Monday standup.m4a
transcription_model: ggml-large-v3-turbo.bin
language: en
participants:
  - Al
  - Brent
  - Corey
  - Danny
  - Gary
  - Jasmine
  - John
  - Josh
  - Lindsay
  - Magnuson
  - Lori
  - Lucas
  - Mario
  - Tony
  - Zija
tags:
  - standup
  - sprint-planning
  - linear
  - estimation
  - infrastructure
  - rippling
  - cloudflare
  - product
topics:
  - Two-week sprint cadence, backlog prioritization, and burndown behavior
  - Fibonacci / point estimation in Linear and task breakdown rules
  - Tomorrow’s planning expectations (product owners, backlog, estimates)
  - IT roadmap (Epic, CMMC, Rippling, internal DNS, Cloudflare agent, MDM)
  - Ultra, Aries, Clear, and EOS product tracks and near-term demos
  - All-hands meeting cadence and time changes (Monday touchpoint, Tuesday/Friday)
cursor_prompt_version: meeting_note:v1
transcript_path: "[[Tooling/transcripts/2026-04-20T12-16-Monday-standup.txt]]"
---

## Summary

The group discussed moving toward a stronger **two-week sprint rhythm** (Tuesday planning through Friday show-and-tell), keeping work **front-loaded in planning** so mid-sprint churn does not distort burndowns. They covered **prioritization strategies** (for example risk-first vs shortest-task-first) and how that applied recently to Aries and EOS. There was a detailed walkthrough of **backlog ordering, estimation, and burndown charts** in **Linear**, including Fibonacci-style points, a rule of thumb to break down work over roughly half a day, using **Claude with Linear/MCP** to turn voice notes into structured issues, and a nudge for people to connect Linear’s **MCP server** in Claude on their own accounts.

**Tomorrow** was framed as the day to assign **product owners per product**, improve clarity on the “customer” for decisions, and end the day with at least one **backlog ticket with checkboxes** plus **sub-tasks and estimates** near the top. **Danny** was out sick; **John** and **Lori** (and **Al**, Philippines) were noted as traveling this week. An **Aries** planning touchpoint with **John** and **Brent** around contract and requirements alignment was mentioned as moved forward.

**IT and security posture** updates included a **lunch session with Tim O’Neil from Epic** (not Tim Cook—joke corrected) on **CMMC** levels one and two, **Rippling**-driven SaaS provisioning/deprovisioning, need for **primary internal DNS** when on the company VPN, running a **Cloudflare** agent on laptops for broader protection than VPN-only-on-demand use, eventual **MDM** with **Epic** as managed IT, and explicitly **not** combining two “Sparks” this week in favor of foundational work.

**Product direction** covered **Ultra** transportability/metrics and commercialization angles (including lower-cost hardware variants and competitive cells such as Molicel vs South 8), **Clear** first-customer requirements, **EOS** with **Amentum** as a concrete prospect for a **globe / bases** experience using **unclassified** data first, and acknowledgment of a **near-term security/data-access bottleneck** for deeper base detail. **Funding**: someone asked about a **second round in April**; the answer given was **no updates yet**.

The meeting closed with a **round robin** of individual focus (Snowflake, OIBC/Clear integration, Dallas system diagrams, investor/NDA/audit work, Aries alignment deck for **Brent** and **John**, chamber testing at **1970 °C**, Claude Design/Figma exploration, etc.), a reminder to define a **confirmable milestone** for the **next** show-and-tell, and a long discussion of **changing standup timing and frequency**: consensus to move key meetings toward **9:30** on some days, keep a **shorter Monday** all-team touch (discussion landed around **10:30 Monday**), emphasize **in-person Tuesday** for planning, and keep **Friday** demos with some debate on in-person vs remote; **Friday demo time** in the audio is somewhat inconsistent (**1:30** vs **9:30** mentioned—treat exact times as **not fully settled** from this transcript alone). Breakouts were suggested after the main room.

---

## Decisions

- **Spark hardware**: Do **not** combine two Sparks this week; prioritize foundational work first (naming consistency was noted as a minor factor).
- **Meeting cadence** (high level, per discussion): Reduce daily full-team standups; keep **Linear/standup-style** updates at the project level as needed; align **Tuesday** with heavy **planning** (prefer **in-person**); **Friday** remains the **demo** anchor; add or keep a **Monday** short **all-team** touch to support culture and prep for Tuesday. Exact final calendar was still being “jotted down” at the end—details may be confirmed outside this recording.

---

## Action items

- **By end of day tomorrow**: At least one **backlog** item with **checkboxes**, with priority items **split into sub-issues** and **estimated** (as stated in the planning guidance).
- **Tomorrow**: Better **assignment of product owner** (and customer clarity) **per product** for mid-sprint decisions.
- **Team**: Connect **Linear MCP** in Claude (individual accounts); offer was made to help anyone who needs setup.
- **Today / ahead of planning**: Each person and project team should think about a **concrete milestone** for the **show-and-tell two Fridays out** and reflect that in Linear tasking (not a long laundry list of tiny “done” tasks).
- **Facilitator** (speaker who offered): Consolidate the **meeting-time / cadence** discussion into something distributable (e.g., calendar update).

---

## Open questions

- **Amentum / EOS**: Whether any **follow-up** came back from their side about **who to connect with internally** (roughly three-week window mentioned in a prior call); transcript records **no known response yet**.
- **EOS sprint emphasis**: Tradeoff between a **military-bases-forward** user story vs other tracks; discussion leaned toward **GIS-first, top-down** experience that also supports multi-site data center customers, without forcing an either/or immediately.
- **Friday demo start time**: Transcript references both keeping **1:30** and **9:30** for Friday—**which applies** should be confirmed with the published calendar.

---

## Risks

- **Security / classified vs unclassified data** for base- and building-level **EOS** demos; plan is to proceed with **public / US unclassified** data and **one** well-chosen location for deeper demo narrative, accepting limits until more data is shared.
- **April funding round**: **No update** in-meeting; timeline uncertainty remains.
