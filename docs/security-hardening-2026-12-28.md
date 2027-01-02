# Windows endpoint security hardening — December 28, 2026
> **Public sanitization notice:** Internal system codenames and repository paths have been replaced with role descriptions and sanitized public journal links. Detailed operational evidence remains private.

**Disposition:** Scoped operational acceptance passed; ASR observation and wider assurance remain open. Owner-executed changes and terminal evidence, not an independent audit.

## Implemented and verified

- Microsoft Defender Antivirus, real-time and behavior monitoring, network inspection and tamper protection remained active. Existing potentially unwanted application protection, Controlled Folder Access, virtualization-based integrity, protected LSA and disk encryption were checked and preserved.
- An administrative test was prevented by Defender's script scanning. Detection and remediation records (1116 and 1117) were matched exactly in the central Wazuh platform using original Windows event XML and the common detection correlation identifier. This validates the observed prevention and telemetry path, not an infection diagnosis; no security bypass was attempted.
- Native Windows Firewall blocked-packet logging was integrated with a custom Wazuh 5 decoder. Test-space IPv4/IPv6 UDP, TCP and ICMP samples normalized correctly; allowed traffic and unrelated input did not match. Promotion and live indexing were verified. Native raw logs retained their original content.
- Seven additional attack surface reduction (ASR) rules were configured in audit mode only; all seven verified. Seven configuration-change records matched centrally. No audit or block trigger was observed in the initial short window; effectiveness and application compatibility are not demonstrated.
- Security, Sysmon and Windows Firewall operational event log capacity increased from 20 to 128 MiB, 64 to 256 MiB, and 1 to 4 MiB respectively. Existing circular mode preserved; no logs cleared or extra auditing enabled. Actual future retention duration requires measurement.

## Acceptance evidence (sanitized)

| Check | Observed result |
|---|---|
| Initial selected firewall delivery | 2/2 exact central matches; 123 of 125 local records intentionally excluded from forwarding (98.4% reduction in that sample) |
| Reboot | 8/8 selected records exact centrally; zero excluded records indexed in the scoped comparison |
| Final collection adjustment | 3 fresh records indexed; no historical replay observed in the sample |
| ASR configuration | 7/7 effective audit settings and 7/7 correlated configuration-change events |
| Health | Protected endpoint services running; central index healthy, no failed central services reported |

## Boundaries and follow-up

Selected firewall records provide operational telemetry, not complete packet or connection audit coverage or an automated response. Local event retention and filtering are intentionally separate from central collection. The final collector revision passed a service restart and live ingestion, not another reboot. Prolonged collection interruption, rotated-log recovery, independent restore and full control assurance remain unverified. Review ASR after at least seven days (January 4, 2027), extend for representative workloads; do not promote to blocking without separate approval. Recheck retention using observed growth, and final collector persistence at the next planned reboot.

Raw evidence, local paths, network identifiers, rule expressions and recovery material remain private. See [legacy server central acceptance](https://scott-renny.github.io/journal/scoped-security-hardening-and-validation.html) and [program summary](https://github.com/scott-renny/darkstar-labs/blob/main/docs/security-maintenance-closeout-2026-12-28.md) for cross-system context.
