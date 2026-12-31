# DARKSTAR-LT-01
### Windows endpoint engineering and administration

Part of [DARKSTAR-LABS](https://github.com/scott-renny/darkstar-labs) · [Portfolio](https://scott-renny.github.io/)

This project documents a Windows 11 engineering endpoint used for administration, training and multicloud development. It complements [DARKSTAR-MAIN-01](https://github.com/scott-renny/darkstar-main-01), the Linux workstation.

## Engineering baseline

Recorded December 2026; not a fresh live audit.

| Capability | Status |
|---|---|
| Hostname standardization | Completed |
| PowerShell 7, Winget, VS Code | Installed and validated; development extensions configured |
| Docker Desktop | Updated; engine and disposable hello-world execution verified |
| WSL | Docker Desktop WSL 2 backend validated; separate development distribution intentionally not required |
| AWS CLI, Azure CLI, Google Cloud SDK | Installed, updated and version-checked |
| Infrastructure and scripting tools | Terraform, Python, Git, GitHub CLI and PSScriptAnalyzer validated |
| Remote access | Tailscale service and SSH to the legacy server verified; GitHub SSH access verified |
| SSH to MAIN-01 | Authorized access verified after Tailscale restart and full reboot, December 19 |
| Endpoint monitoring | Wazuh 5.0.0 agent; fresh private-overlay telemetry, Defender test detection/quarantine and Controlled Folder Access ingestion verified |
| Endpoint protection and recovery | Defender correlation, selected firewall telemetry, ASR audit configuration and retention changes validated; runtime ASR observation and independent recovery open |


## Endpoint engineering role

```mermaid
flowchart TD
    A[Windows administration and learning endpoint] --> B[Cloud and development tooling]
    A --> C[Remote administration]
    A --> D[Docker and WSL backend]
    A --> E[Endpoint protection and monitoring]
    A -. Open verification gate .-> F[Independent recovery and off-site validation]
```

Based on the documented December 2026 baseline. Source: [baseline and acceptance](docs/baseline.md). This is not a new endpoint audit.

## Engineering records

- [Windows endpoint security acceptance — 2026-12-28](docs/security-hardening-2026-12-28.md) — scoped technical acceptance; broader assurance, retention and recovery remain open.

- [Baseline and acceptance](docs/baseline.md)
- [Read-only endpoint audit](scripts/Get-EndpointBaseline.ps1) — integrity, static analysis and elevated/standard-user execution verified.
- [December 18 endpoint maintenance and telemetry journal](https://scott-renny.github.io/journal/validating-darkstar-lt-01-monitoring.html)
- [Historical maintenance journal](https://scott-renny.github.io/journal/maintaining-darkstar-laptop-and-atlas.html)
- [Project Hermes](https://github.com/scott-renny/project-hermes) — retired historical Windows provisioning framework; LT-01 now owns the [imported Windows framework](framework/windows). Exact pinned source integrity and fresh isolated Windows regression are verified: 382 passed, zero failed or skipped; 15 module manifests valid. No live workstation change or recovery acceptance is implied. See [transition record](docs/hermes-transition.md).
- [DARKSTAR-CLOUDS](https://github.com/scott-renny/darkstar-clouds) — cloud labs and Terraform learning.

## Security and boundaries

No credentials, private addresses, device identifiers, raw audit reports or recovery keys belong in this public repository. Governance and disaster recovery remain under private DARKSTAR-GRC. Windows and existing proprietary tooling are endpoint/learning exceptions, not a change to the infrastructure FOSS requirement. No new live cloud spending or control acceptance is implied.

## Next steps

Local maintenance and core endpoint security checks are complete for this scope. MAIN-01 was offline at the original check; authorized SSH was subsequently validated during its commissioning. Verify monitoring from a genuinely off-site connection when available, confirm independent access to the encryption recovery key without disclosing it, and document recovery after the planned DRP implementation is separately approved and tested. The scoped commissioning and maintenance evidence below does not imply formal GRC control acceptance.

## December 16 scoped verification

December 16 follow-up: hostname confirmed, Docker client and engine 29.10.1 and disposable hello-world execution passed; WSL 3.0.5.0 reported docker-desktop running under WSL 2. A separate Linux development distribution was not verified. Remote-access software presence was checked, not connectivity. No full audit, recovery acceptance or legacy infrastructure retirement is implied.

## December 18 commissioning follow-up

Scoped operational validation completed: selected application updates, removal of unused consumer components, signed-driver/device health review, Docker execution, cloud and development CLI checks, PowerShell static analysis, and GitHub/legacy-server SSH connectivity. The standalone Linux development distribution was deliberately omitted because Linux administration is performed on the existing Linux systems.

Endpoint monitoring was upgraded and migrated to the standardized identity. A manager metadata synchronization issue was resolved before the legacy agent registration was removed. Local configuration assessment and file integrity scans completed; manager-side scan metadata and a controlled Sysmon alert were verified. The transport was then moved to the existing private overlay network and fresh alert delivery was confirmed. Enrollment remained closed; no new inbound service or firewall rule was introduced. Actual off-site validation and formal recovery acceptance remain outstanding.

The native endpoint security assessment verified Defender, ransomware and cloud protection, firewall profiles, Secure Boot, ready TPM, active OS volume encryption and enabled Windows RE. The existing read-only audit passed static analysis and both elevated and standard-user execution. Non-elevated Secure Boot was correctly reported as unknown due to privilege limitations. These are scoped observations, not CIS compliance or restoration evidence.

See [baseline and acceptance](docs/baseline.md) for the scoped evidence and remaining dependencies. No secrets, private network addresses, raw logs, or identity keys are published.

December 19 cross-system evidence: LT-01 verified Conftest's Linux release SHA-256 and GitHub artifact provenance before a matching archive was installed on MAIN-01. This was verification of a Linux artifact, not a new Windows Conftest installation. See [MAIN-01 toolkit record](https://github.com/scott-renny/darkstar-main-01/blob/main/docs/build/commissioning-journal.md#entry-009--engineering-toolkit-and-final-commissioning-health-checkpoint-2026-12-19).

## December 21–22 Wazuh 5 checkpoint

Wazuh 5 agent service and telemetry to Atlas verified. Defender detected/quarantined the benign EICAR fixture; Controlled Folder Access blocked a protected-folder modification and the event appeared centrally. Targeted obsolete migration artifacts and test files were removed without changing the active configuration or weakening Defender/firewall controls. [Endpoint baseline](docs/baseline.md) · [Central acceptance](https://github.com/scott-renny/project-atlas/blob/main/docs/evidence/atlas-v1-wazuh5-2026-12-21.md).

December 22: approved SSH reconnect after the Atlas reboot and fresh centralized telemetry confirmed within the server maintenance scope. [Sanitized maintenance acceptance](https://github.com/scott-renny/project-atlas/blob/main/docs/evidence/atlas-v1-production-maintenance-2026-12-22.md).
