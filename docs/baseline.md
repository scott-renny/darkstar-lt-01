# Endpoint baseline and acceptance
> **Public sanitization notice:** Internal workstation, endpoint and legacy-server identifiers have been replaced with role descriptions. Linked public records are sanitized summaries; detailed operational evidence remains private.

Recorded work: December 6–13, 2026. Documentation established December 16.

| Check | Acceptance criterion | Status |
|---|---|---|
| Host identity | Standard hostname | Recorded complete |
| Docker | Disposable hello-world container succeeds | Recorded pass |
| WSL | Required Docker backend starts | Verified; separate development distribution intentionally unnecessary |
| SSH | Intended access verified for required systems | Legacy server and GitHub access verified; Linux workstation offline at final check; negative authorization tests not revalidated |
| Endpoint protection | Firewall, encryption, Secure Boot, Defender and updates assessed | Core local checks passed; formal GRC control assessment remains open |
| Endpoint monitoring | Standard identity active; Sysmon and file integrity data reach manager | Verified on private overlay; independent off-site test outstanding |
| Recovery | DRP design documented; approved implementation and successful restore needed | Dependency |
| Audit script | Run without elevation; review output and unknown states | Passed in elevated and standard-user sessions; expected privilege-limited Secure Boot result |

Preserve the existing laptop customization and configuration. Hermes remains independent; no provisioning or integration is required. Keep raw evidence private and publish only reviewed summaries. Formal control acceptance requires GRC review. NetBird migration remains deferred.

## December 16 follow-up

December 16 follow-up: hostname confirmed, Docker client and engine 29.10.1 and disposable hello-world execution passed; WSL 3.0.5.0 reported docker-desktop running under WSL 2. A separate Linux development distribution was not verified. Remote-access software presence was checked, not connectivity. No full audit, recovery acceptance or legacy infrastructure retirement is implied.

## December 18 commissioning follow-up

The following results are based on operator-provided command output, not an independent live audit.

| Check | Observed outcome |
|---|---|
| Software maintenance | Selected application upgrades and Google Cloud SDK update succeeded; no remaining known-version Winget upgrades at the time of the final check; one unknown-version package was not assessed |
| Hardware health | No present devices reported a non-OK status; reviewed core drivers were signed; Windows Update driver search returned no available updates |
| Battery | Reported full charge capacity approximately matched design capacity; no material capacity loss indicated by the report |
| Development tooling | Git, GitHub CLI, VS Code, Python, PowerShell, AWS/Azure/Google Cloud CLIs, Terraform and PSScriptAnalyzer version or functionality checks completed; relevant editor extensions installed |
| Docker / WSL | Docker engine started successfully; existing hello-world image ran in a disposable container; Docker WSL backend retained; no separate Linux distribution added |
| Network diagnostics | TShark reported its version and available capture interfaces; packet capture itself was not exercised |
| Remote administration | Tailscale service running; SSH authenticated to the existing Linux server; GitHub SSH repository access worked |
| Endpoint protection | Controlled Folder Access blocked writes to protected Documents folders; an existing alternative user module path was used without disabling protection |
| Wazuh lifecycle | Agent and manager versions matched; standardized agent identity registered, verified active and receiving events; superseded endpoint registrations removed |
| Security monitoring | Manager metadata synchronization recovered after a controlled restart; local SCA scan and FIM scan completed; manager-side FIM start/end recorded; real-time monitoring resumed |
| Private overlay transport | TCP connectivity, authenticated Wazuh connection and a controlled Sysmon-derived alert received by the manager; off-site operation not yet tested |
| Reboot indicators | Windows Update and component servicing checks showed no pending reboot at the time checked |

### Native security and repository audit follow-up (December 18)

| Check | Observed outcome |
|---|---|
| Defender | Normal active mode; antivirus, real-time, behavior, download and network inspection protections and tamper protection enabled; signature age reported 0 days |
| Ransomware and cloud protection | Controlled Folder Access and PUA protection enabled; advanced cloud reporting and safe sample submission configured |
| Firewall | All three effective profiles enabled; default inbound Block and outbound Allow |
| Firmware and encryption | Secure Boot confirmed by elevated command; TPM present, ready, enabled and activated, not locked out; OS volume used-space-only encryption complete (100% reported), XTS-AES 128, protection on, TPM and numerical recovery password protectors present |
| Recovery environment | Windows RE enabled; neither recovery-key accessibility nor a restore was verified |
| Security services | Defender, network inspection, firewall, Windows Security, Wazuh and Tailscale running |
| Audit script | Reviewed Git blob `8f5c08dd5b6365990df376f79123d1a6bef54c02` matched local clone; PSScriptAnalyzer reported no diagnostics; elevated and standard-user JSON execution passed. Standard-user Secure Boot correctly returned unknown (insufficient privilege); independent elevated result was true. |
| Linux workstation SSH | Tailnet peer offline at final check; SSH alias present, live authentication deferred to Linux workstation commissioning |

### Acceptance boundaries

- No independent restore or disaster recovery acceptance is claimed. Recovery remains dependent on the approved DARKSTAR-GRC DRP.
- Core native security checks and audit script runtime validation passed based on operator output; formal GRC control effectiveness and CIS compliance remain unassessed. A recovery password protector exists; independent retrieval must still be confirmed privately.
- The Windows 11 Enterprise assessment policy was observed running on a Windows 11 Home endpoint. A completed scan is not a claim of CIS benchmark compliance; applicability of findings must be assessed separately.
- Actual off-site overlay connectivity is not proven by a test performed at home. Validate during the next appropriate off-site opportunity. The endpoint will require reassessment during the planned NetBird migration.
- Linux workstation was offline at the final check; live SSH acceptance is a dependency of its commissioning.
- No new infrastructure automation service was deployed; centralized patching and AI-assisted SOC integration remain future work.

Only sanitized summaries are published. Raw evidence and addressing details remain private.

## December 19 cross-system follow-up

The designated laptop successfully authenticated to Linux workstation after the workstation's Tailscale upgrade and SSH readiness repair, including a deliberate Tailscale service restart. This supersedes the earlier availability blocker for the scoped positive path; a subsequent controlled workstation reboot also passed authorized laptop SSH; fresh denial tests and off-site validation remain open. See the [Linux workstation commissioning journal](https://scott-renny.github.io/journal/linux-workstation-commissioning-monitoring.html). The legacy server manager reported both endpoint agents active after Linux workstation onboarding; no new laptop settings were changed.

## December 20 hardware authentication follow-up

Owner-provided Linux discovery and PIN-authenticated metadata confirmed the assigned USB FIDO2 authenticator. Its legacy registration in a supported service was replaced only after alternate factors were tested; subsequent sign-in passed. An existing resident credential on a separate identity provider was preserved. Windows-based enrollment of alternate keys is deferred until physical laptop access; no Windows login or SSH hardware-key change, recovery drill, or local re-provisioning was performed. Detailed account inventory and troubleshooting are private GRC evidence.

## December 21–22 Wazuh 5 production acceptance

- Agent 5.0.0, service automatic/running, private-overlay telemetry verified centrally.
- Defender Operational channel collected; EICAR detection (1116) and remediation (1117), plus Controlled Folder Access block (1123) confirmed centrally. Test fixture removed. Defender real-time, behavior, firewall and tamper protection remained enabled; Controlled Folder Access not bypassed.
- Migration/transfer and identified residual artifacts removed; owner manually removed six protected Documents items and verified absence. Current active configuration hash unchanged; no claim of secure erasure or full endpoint assurance.
- Independent recovery and broader control/coverage tests remain open. [Central acceptance](https://scott-renny.github.io/journal/wazuh5-production-acceptance.html).

## December 22 — legacy server post-maintenance access checkpoint

Owner reconnected from Windows endpoint to legacy server using approved SSH after the controlled server reboot; recent telemetry from Windows endpoint and the other two agents was confirmed centrally. No additional Windows endpoint configuration or endpoint tests in this server maintenance scope. [Sanitized maintenance acceptance](https://scott-renny.github.io/journal/legacy-server-production-maintenance.html).
