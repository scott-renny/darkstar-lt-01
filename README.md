# DARKSTAR-LT-01
### Windows endpoint engineering and administration

Part of [DARKSTAR-LABS](https://github.com/scott-renny/darkstar-labs) · [Portfolio](https://scott-renny.github.io/)

This project documents a Windows 11 engineering endpoint used for administration, training and multicloud development. It complements [DARKSTAR-MAIN-01](https://github.com/scott-renny/darkstar-main-01), the Linux workstation.

## Engineering baseline

Recorded December 2026; not a fresh live audit.

| Capability | Status |
|---|---|
| Hostname standardization | Completed |
| PowerShell 7, Winget, VS Code | Installed |
| Docker Desktop | Hello-world validation recorded |
| WSL | Installed; distribution configuration pending |
| Azure CLI and Google Cloud SDK | Installed |
| Remote access | Tailscale configured; restricted access to central Floci lab recorded |
| SSH to MAIN-01 | Follow-up required |
| Endpoint hardening and recovery | Assessment pending |

## Engineering records

- [Baseline and acceptance](docs/baseline.md)
- [Read-only endpoint audit](scripts/Get-EndpointBaseline.ps1) — authored, runtime testing pending.
- [Maintenance journal](https://scott-renny.github.io/journal/maintaining-darkstar-laptop-and-atlas.html)
- [Project Hermes](https://github.com/scott-renny/project-hermes) — existing reusable Windows provisioning toolkit; reuse rather than duplicate.
- [DARKSTAR-CLOUDS](https://github.com/scott-renny/darkstar-clouds) — cloud labs and Terraform learning.

## Security and boundaries

No credentials, private addresses, device identifiers, raw audit reports or recovery keys belong in this public repository. Governance and disaster recovery remain under private DARKSTAR-GRC. Windows and existing proprietary tooling are endpoint/learning exceptions, not a change to the infrastructure FOSS requirement. No new live cloud spending or control acceptance is implied.

## Next steps

Validate the audit script locally, review endpoint protections, resolve SSH configuration, evaluate Hermes reuse, and document recovery after DRP approval. Formal live audits remain deferred until after Christmas.
