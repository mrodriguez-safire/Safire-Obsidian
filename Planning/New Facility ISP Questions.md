# AT&T Fiber — Questions to Ask for Full ONT/Gateway Bypass

Use these questions when speaking with AT&T support or (ideally) the installation technician. Each question includes **why you’re asking** and a breakdown of any **acronyms** used.

---

## 1) “Is my service GPON or XGS-PON?”
**Why we’re asking:**  
This determines the type of fiber network you’re on. If it’s **PON-based** (common with AT&T), bypassing the ISP ONT is harder because the ONT is part of the authentication and optical link.

**Acronyms:**
- **GPON** = *Gigabit Passive Optical Network*
- **XGS-PON** = *10 Gigabit Symmetric Passive Optical Network*
- **PON** = *Passive Optical Network*

---

## 2) “Is the connection PON or Active Ethernet?”
**Why we’re asking:**  
If it’s **Active Ethernet**, bypass is usually straightforward (use the correct optic/transceiver). If it’s **PON**, you generally need an ONT (theirs or a compatible replacement).

**Acronyms:**
- **PON** = *Passive Optical Network*
- **Active Ethernet** = dedicated fiber Ethernet (not shared PON)

---

## 3) “What OLT platform am I connected to?”
**Why we’re asking:**  
The OLT model/vendor can determine what ONTs are compatible. If you attempt an ONT-stick bypass, compatibility with the OLT is critical.

**Acronyms:**
- **OLT** = *Optical Line Terminal* (ISP-side fiber headend equipment)

---

## 4) “Do you allow customer-owned ONTs?”
**Why we’re asking:**  
This is the policy gatekeeper question. If the answer is “no,” any bypass becomes unsupported/DIY and may break later.

**Acronyms:**
- **ONT** = *Optical Network Terminal* (fiber modem / fiber termination device)

---

## 5) “Can you provision or register my own ONT on your network?”
**Why we’re asking:**  
Even if you buy compatible hardware, the ISP must register/activate it. If they won’t provision it, it won’t come online.

**Acronyms:**
- **ONT** = *Optical Network Terminal*
- **Provision** = activate/register the device on the ISP system

---

## 6) “Do you support an ‘SFP ONT module’ (ONT stick) instead of the ONT box?”
**Why we’re asking:**  
An ONT stick lets you insert fiber termination directly into your router/switch (like UniFi gear), eliminating the separate ONT box.

**Acronyms:**
- **SFP** = *Small Form-factor Pluggable* (removable module format)
- **ONT** = *Optical Network Terminal*

---

## 7) “If yes, what ONT models / ONT sticks are supported?”
**Why we’re asking:**  
Only certain ONTs work with certain ISP OLT systems. This avoids wasting money on incompatible modules.

**Acronyms:**
- **ONT** = *Optical Network Terminal*
- **OLT** = *Optical Line Terminal*

---

## 8) “Do you require 802.1X authentication for internet service?”
**Why we’re asking:**  
If 802.1X is required, authentication is often tied to AT&T equipment/certificates, making third-party replacement difficult.

**Acronyms:**
- **802.1X** = port-based network authentication standard

---

## 9) “Is authentication tied to the ONT serial number?”
**Why we’re asking:**  
If auth is tied to ONT serial, replacement might be possible only if AT&T can register the new ONT.

**Acronyms:**
- **ONT** = *Optical Network Terminal*

---

## 10) “Is authentication tied to the gateway certificate (BGW device certificate)?”
**Why we’re asking:**  
If the gateway certificate is required, you often cannot fully remove the AT&T gateway without an unsupported workaround.

**Acronyms:**
- **BGW** = AT&T gateway device line (e.g., BGW320)
- **Certificate** = cryptographic identity used for authentication

---

## 11) “Do you use LOID/SLID (or similar) credentials for ONT registration?”
**Why we’re asking:**  
Some ISPs authenticate ONTs using an identifier credential. If AT&T uses this and provides it, you could use your own ONT.

**Acronyms:**
- **LOID** = *Line ONU Identifier*
- **SLID** = *Service Location ID*
- **ONU** = *Optical Network Unit* (often interchangeable with ONT)

---

## 12) “If yes, can you provide my LOID/SLID and any required password?”
**Why we’re asking:**  
Without the credential values, you can’t configure a third-party ONT/ONT stick.

**Acronyms:**
- **LOID** = *Line ONU Identifier*
- **SLID** = *Service Location ID*

---

## 13) “What connector type is used on the fiber handoff — SC/APC or LC?”
**Why we’re asking:**  
This determines what fiber patch cable you need and can hint at service type (PON often uses SC/APC).

**Acronyms:**
- **SC** = fiber connector type (square push-pull)
- **APC** = *Angled Physical Contact* (green connector; common for PON)
- **LC** = smaller fiber connector type (common for SFP optics)

---

## 14) “Is the fiber single-mode or multi-mode?”
**Why we’reasking:**  
Your optic/transceiver must match the fiber type. ISPs almost always use single-mode, but confirm.

**Acronyms:**
- **SMF** = *Single-Mode Fiber*
- **MMF** = *Multi-Mode Fiber*

---

## 15) “What optical spec is required (wavelength / type)?”
**Why we’re asking:**  
PON optics differ from normal Ethernet optics. Wavelength/spec must match or it will not link.

**Acronyms:**
- **Optics** = transceiver modules (laser/light conversion)

---

## 16) “Is the fiber delivered via a removable module (SFP), or fixed ONT port?”
**Why we’re asking:**  
If it’s already an SFP module, bypass may be easier. Fixed ONT ports usually require ONT stick or other termination.

**Acronyms:**
- **SFP** = *Small Form-factor Pluggable*
- **ONT** = *Optical Network Terminal*

---

## 17) “Is internet service untagged, or delivered on a VLAN?”
**Why we’re asking:**  
If VLAN tagging is required and you don’t configure it on your router, the connection won’t work.

**Acronyms:**
- **VLAN** = *Virtual LAN* (traffic tagging)

---

## 18) “If VLAN tagging is required, what VLAN ID is used for internet?”
**Why we’re asking:**  
You need the exact VLAN number to configure your UniFi WAN correctly.

**Acronyms:**
- **VLAN ID** = VLAN number (example: 10, 100, etc.)

---

## 19) “Do IPTV or voice run on separate VLANs?”
**Why we’re asking:**  
If you have AT&T TV/phone, bypassing equipment may break those services unless you replicate VLANs and routing.

**Acronyms:**
- **IPTV** = *Internet Protocol Television*
- **VLAN** = *Virtual LAN*

---

## 20) “Are there QoS requirements for the service?”
**Why we’re asking:**  
Some providers require specific traffic marking/prioritization. Usually not required, but good to confirm.

**Acronyms:**
- **QoS** = *Quality of Service* (traffic prioritization)

---

## 21) “Can you provide a 10GbE Ethernet handoff?”
**Why we’re asking:**  
If bypass isn’t allowed, a 10GbE handoff ensures your 5Gb service isn’t bottlenecked.

**Acronyms:**
- **10GbE** = *10 Gigabit Ethernet*

---

## 22) “Does the ONT support 10GbE output (or at least 5GbE)?”
**Why we’re asking:**  
If the ONT output is only 1GbE, you’ll never see full 5Gb speeds.

**Acronyms:**
- **ONT** = *Optical Network Terminal*
- **5GbE** = *5 Gigabit Ethernet*
- **10GbE** = *10 Gigabit Ethernet*

---

## 23) “Can you provide an SFP+ handoff instead of RJ45 Ethernet?”
**Why we’re asking:**  
This would allow a direct module-style handoff into your UniFi gateway. Rare in residential AT&T, but worth asking.

**Acronyms:**
- **SFP+** = *10 Gigabit SFP module format*
- **RJ45** = standard copper Ethernet connector

---

## 24) “Is the ONT mandatory per AT&T policy?”
**Why we’re asking:**  
If policy requires their ONT, that ends official bypass attempts.

**Acronyms:**
- **ONT** = *Optical Network Terminal*

---

## 25) “Is the BGW gateway mandatory per AT&T policy?”
**Why we’re asking:**  
AT&T often requires their gateway for authentication. If it’s mandatory, full bypass isn’t officially possible.

**Acronyms:**
- **BGW** = AT&T gateway line (e.g., BGW320)

---

## 26) “If I use my own router, do you officially support IP Passthrough?”
**Why we’re asking:**  
If bypass isn’t allowed, IP Passthrough is the best supported alternative to let your router receive the public IP.

**Acronyms:**
- **IP** = *Internet Protocol*
- **IP Passthrough** = mode where the public IP is assigned to your router

---

## 27) “If I remove AT&T equipment, will support still troubleshoot the line?”
**Why we’re asking:**  
Even if bypass works technically, you don’t want to lose support during outages.

**Acronyms:**  
(None)

---


# Additional Notes
