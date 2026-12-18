# Endpoint baseline and acceptance

Recorded work: December 6–13, 2026. Documentation established December 16.

| Check | Acceptance criterion | Status |
|---|---|---|
| Host identity | Standard hostname | Recorded complete |
| Docker | Disposable hello-world container succeeds | Recorded pass |
| WSL | Required Docker backend starts | Verified; separate development distribution intentionally unnecessary |
| SSH | Intended access verified for required systems | Legacy server and GitHub access verified; MAIN-01 and negative authorization tests not revalidated |
| Endpoint protection | Firewall, encryption, Secure Boot, Defender and updates assessed | Scoped update and Controlled Folder Access evidence recorded; full control assessment pending |
| Endpoint monitoring | Standard identity active; Sysmon and file integrity data reach manager | Verified on private overlay; independent off-site test outstanding |
| Recovery | Approved DRP and successful restore | Dependency |
| Audit script | Run without elevation; review output and unknown states | Pending |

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

### Acceptance boundaries

- No independent restore or disaster recovery acceptance is claimed. Recovery remains dependent on the approved DARKSTAR-GRC DRP.
- The repository audit script was not run in this session; full endpoint security control acceptance remains open. The available command excerpts do not independently establish the complete firewall, disk encryption or Secure Boot state.
- The Windows 11 Enterprise assessment policy was observed running on a Windows 11 Home endpoint. A completed scan is not a claim of CIS benchmark compliance; applicability of findings must be assessed separately.
- Actual off-site overlay connectivity is not proven by a test performed at home. Validate during the next appropriate off-site opportunity. The endpoint will require reassessment during the planned NetBird migration.
- MAIN-01 SSH acceptance was not revalidated during this session.
- No new infrastructure automation service was deployed; centralized patching and AI-assisted SOC integration remain future work.

Only sanitized summaries are published. Raw evidence and addressing details remain private.
