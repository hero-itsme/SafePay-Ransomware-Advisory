# SafePay Mitigation Checklist (ON2IT — CISA AA26-293A / CPG aligned)

## Priority 1 — Identity & Access (blocks SafePay's primary access path)
- [ ] Phishing-resistant MFA on ALL VPN, RDP gateways, and remote-management logins, including service and vendor accounts [CPG 3.F]
- [ ] Verify firewall/VPN authentication policies: no local-account fallback that bypasses MFA (NCC Group Fortigate finding)
- [ ] Remove direct internet RDP exposure; place remote access behind zero-trust access broker
- [ ] Enforce NIST-aligned passwords: 15–64 characters, no reuse, no hints, lockout after failed attempts [CPG 3.B/3.C/3.E]
- [ ] Monitor infostealer/breach credential feeds; reset any exposed account immediately
- [ ] Just-in-Time (JIT) / time-based access for admin accounts [CPG 3.G]

## Priority 2 — Patching & Attack Surface
- [ ] Patch KEVs on internet-facing systems urgently [CPG 2.B], specifically:
      CVE-2020-3259, CVE-2023-20269, CVE-2023-27532, CVE-2024-40711, CVE-2024-40766
- [ ] Disable unused ports; filter traffic from unknown/untrusted origins to remote services
- [ ] Segment networks so VPN users cannot reach every file share and server [CPG 3.I]

## Priority 3 — Endpoint Hardening
- [ ] Tamper protection enabled for Defender/EDR [CPG 3.M-adjacent]
- [ ] Restrict/disable command-line and scripting permissions where feasible [CPG 3.M]
- [ ] Application control blocking FileZilla, Rclone, WinRAR, 7-Zip on servers
- [ ] Restrict external Microsoft Teams access and Quick Assist to approved users; verify help-desk contacts via known channel

## Priority 4 — Recovery & Resilience
- [ ] Immutable, encrypted, offline backups covering entire data infrastructure [CPG 3.K]
- [ ] Regularly tested restoration processes; multiple copies in segmented locations [CPG 3.I/3.O]
- [ ] Block NAS factory-reset capability from production network
- [ ] Quarterly recovery exercises including ESXi/hypervisor scenarios

## Priority 5 — Monitoring & Response
- [ ] Network monitoring for lateral movement [CPG 4.B]; EDR coverage on servers, not just workstations
- [ ] Deploy detection rules from `detection/` in this repository
- [ ] Pre-stage IR playbook: isolate, terminate sessions, revoke tokens, preserve evidence
- [ ] Reporting channels ready: FBI IC3 (US), local CERT / CERT-In, CISA 24/7 ops
