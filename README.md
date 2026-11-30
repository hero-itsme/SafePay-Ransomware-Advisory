# ON2IT CTI Advisory: SafePay Ransomware

**Advisory ID:** ON2IT-CTI-2026-1129-SA001
**TLP:** CLEAR
**Date:** 2026-11-30
**Threat:** SafePay Ransomware (non-RaaS, LockBit-derived, double extortion)
**Relevance:** ON2IT customer profile (SMB/mid-market, manufacturing, MSP/supply-chain exposure, EU + US footprint)

## Repository Contents

| Path | Description |
|---|---|
| `advisory/ADVISORY_SafePay.md` | Full cyber threat intelligence advisory (ON2IT-relevant) |
| `report/ON2IT_SafePay_CTI_Report.pdf` | Client-ready PDF report |
| `iocs/` | IOCs: IPs, domains/hosts, file hashes (CSV), STIX bundle |
| `detection/safepay.yar` | YARA rule for SafePay ransom note (ransomware.live) |
| `detection/safepay_detection.rules` | Sigma-style behavioral detection guidance |
| `mitre/attack_mapping.csv` | SafePay TTPs mapped to MITRE ATT&CK |
| `mitre/mitigations_checklist.md` | Prioritized mitigation checklist (CISA AA26-293A aligned) |
| `stix/safepay_bundle.json` | STIX 2.1 indicator bundle |

## Sources

- CISA/FBI/USSS Joint Advisory AA26-293A (#StopRansomware: SafePay Ransomware, Oct 20 2026)
- CISA Press Release (Oct 21 2026)
- NCC Group: "Weak Passwords Led to (SafePay) Ransomware...Yet Again"
- CloudSEK Knowledge Base: SafePay Ransomware TTPs, IOCs, Victims & Defense Guide
- Blackpoint Cyber: SafePay Threat Profile (Sep 2025)
- Ransomware.live: SafePay YARA rule & group tracking
- RansomwareWire: SafePay group profile
- Infosecurity Magazine / Black Kite 2026 European Cyber Risk Report
- ENISA Threat Landscape 2026
- MITRE ATT&CK (attack.mitre.org)

## Disclaimer

This advisory is provided "as is" for defensive purposes. IOCs should be verified before blocking. Some listed tools are legitimate administrative software and must not be attributed as malicious without analytical evidence.
