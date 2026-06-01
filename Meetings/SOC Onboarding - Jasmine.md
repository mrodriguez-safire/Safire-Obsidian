# SOC Onboarding — Jasmine
**Date:** 2026-03-30
**Type:** Internal Training / Pre-Meeting Prep
**Attendees:** (Presenter), Jasmine, Danny (joined mid-session)
**Purpose:** Bring Jasmine up to speed on battery fundamentals — State of Charge (SOC), State of Health (SOH), and system architecture — ahead of a meeting with R3's CEO.

---

## 🔋 Battery Fundamentals

### Series vs. Parallel
- **Series (S):** Cells connected end-to-end. Adds **voltage**.
- **Parallel (P):** Cells connected side-by-side. Adds **current (amperage)**.
- Both are used together to hit target voltage and capacity specs.
- **Notation:** `3S6P` = 3 cells in series × 6 parallel = **18 total cells**. Multiply S × P to get cell count.

### Voltage & Current (Water Pipe Analogy)
| Electrical Concept | Water Analogy                                                        |
| ------------------ | -------------------------------------------------------------------- |
| **Voltage**        | Pressure in the pipe (e.g., PSI in a car tire — potential, not flow) |
| **Current (Amps)** | Flow rate of water moving through the pipe                           |
| **Resistance**     | Restriction in the pipe — reduces flow, not pressure                 |
| **Power (Watts)**  | Voltage × Current                                                    |

- **Amps** = Coulombs per second (unit of charge per second)
- **Batteries** only produce **Direct Current (DC)** — current flows one direction only

---

## 📉 State of Charge (SOC) & Voltage Curves

### Key Concept: Non-Linearity
- Cell voltage drops in a **non-linear** curve as it discharges — this is the core challenge.
- The shape of the curve depends heavily on **cell chemistry**.

### Chemistry Comparison

| Chemistry | Voltage Curve Shape | Use Case |
|---|---|---|
| **Li-Ion (NMC)** | Gradual S-curve decline | Drones, EVs — high energy density, lighter |
| **LFP (Lithium Iron Phosphate)** | Nearly flat middle, sharp drop-off at ends | Stationary storage — heavier, more cycles, discharges very low |

- LFP voltage barely moves across most of its capacity (e.g., 3.09–3.1V for a huge range)
- NMC has a more usable slope, making SOC easier to estimate

---

## 🔬 SOC Estimation Methods

### 1. OCV Lookup (Open Circuit Voltage)
- Measure voltage when battery is at **rest** (not under load)
- Requires **30–60 min** of rest for voltage to stabilize
- **NMC:** Works well across the full SOC range (slope is large enough to resolve)
- **LFP:** Only reliable at top or bottom; mid-range slope approaches zero — can't distinguish SOC in the middle

### 2. Coulomb Counting
- Track charge (Coulombs) flowing **in and out** over time: `∫I dt = total charge`
- Implemented via **fuel gauge ICs** (e.g., Texas Instruments chip on the battery team's boards)
- The TI chip measures voltage + current and maintains a running SOC estimate
- TI offers a service: send them discharge/charge cycle data ("golden image") → they return calibration parameters for their chip

### 3. Combined / Modeled Approach
- Batteries can be modeled as a **2RC equivalent circuit** (resistor in series with R-C parallel)
- Accounts for capacitive/inductive behavior under load
- More accurate but complex

---

## 🏥 State of Health (SOH)

- SOH is **significantly harder** than SOC to determine accurately
- Requires understanding how a battery has degraded over its life cycle
- Key variables: **temperature, duty cycle, number of cycles, depth of discharge**
- TI approach: provide cycle data → TI generates internal parameters (proprietary "secret sauce")
- R3's current SOH readings are likely from off-the-shelf components → **accuracy is questionable**

### Open Questions for R3
- [ ] Have they lab-tested their batteries to validate SOH readings?
- [ ] What tolerance is acceptable? (90%? 99%?)
- [ ] Do they have historical cycle data, or only current use data?
- [ ] Is it their batteries or customer batteries?
- [ ] What drone types and duty cycles are involved?

---

## 🏗️ System Architecture Context

### EOS Stack
```
Cell → BOLT (transceiver/transport layer — instantaneous values)
     → STORM (aggregates multiple BOLTs)
     → EOS (aggregates STORMs, runs AI models, energy planning)
```

- **BOLT** captures real-time voltage + current — does **not** compute the SOC curve itself
- **EOS** stores data points over time and runs AI team models to reconstruct/predict the discharge curve
- **Wireless capability** is the key differentiator vs. standard fuel gauges — all batteries can communicate with each other and EOS

### The Core Research Question
> *"How small of a time window of data do we need to predict the entire SOC curve for a given battery?"*

---

## ⚡ Sampling Rate & Coulomb Counting Accuracy

- **Nyquist Criterion:** Must sample at **≥ 2× the frequency** of the fastest changes you want to observe
- Drone loads can swing from a few amps (cruise) to **~80A pulses** very rapidly
- Sampling once per second will **miss fast power pulses**
- Hardware-level fast sampling (MHz range) is feasible with the right chips and topology
- **Dynamic sampling for SOH in drones** — no known prior research found in this specific area

---

## 🤝 R3 Meeting Prep

### Context
- R3 CEO coming in (described as low-key/under-the-radar; based in Culver City)
- He is aware the team has nothing super tangible yet — expectation is set
- Meeting may include lawyers, not necessarily engineers

### Potential Deal Structure
- **Pilot period** first → validate feasibility
- If successful: **$20M over 3 years**

### Our Positioning
- Not overpromising — framing as: "here's our domain expertise, here are the questions we're thinking about"
- Pilot goal: get R3's drone battery data, develop + test SOC/SOH algorithm, assess AI solvability
- Need to define precisely: what data do they have? what accuracy do they need? what battery chemistry/pack specs?

### AI Team's Role
- Determine if SOH/SOC improvement is **AI-solvable** with available data
- Parameterize the problem: do we have the tools to do this?
- Potential model: ingest use-case + cycle data → tune parameters → predict SOH → validate across battery fleet

---

## 📌 Key Takeaways
1. SOC is non-linear — the curve shape is chemistry-dependent and hard to measure in real-time
2. Coulomb counting + OCV lookup are the two main SOC methods; each has limitations
3. SOH is much harder and requires extensive cycle data + potentially proprietary modeling
4. EOS differentiates by adding wireless connectivity and AI-driven curve modeling
5. The pilot with R3 is about scoping feasibility — not committing to a full solution yet
6. Sampling rate matters a lot for drones due to rapid load changes

---

*Notes compiled from onboarding session. Jasmine is now prepped with high-level context for the R3 meeting.*
